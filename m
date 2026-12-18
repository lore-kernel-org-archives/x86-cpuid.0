Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559427;
	b=cGMQrOcAhCRlx7gGtcZMXIae8c3gXJ2Klhux5JTronEcdYujqkmL+mBPHYkB/fPW1ZBu
	 y1E1a+5W+PSb8UXoMKrh121wF4nHHPmiTLX6RXd/d93LmGcPvYW7FUWXJkkiZ/vYNnZR6
	 rsnxmNlz2CbhvaHqtqammvYbhqAt3Vf03trF+ndq8SMKGzhCRhdspHbKAZEslY3BzHRes
	 ZuVzvKkBUjLX0jI8MHom9IiFjctTgu+Vyd8bWD8YcHwraH1a4GUtAZLFLAYjVlKyRPz1D
	 eQwRxZbo2I2shgrR9+EpJMFFY3zbixRRzvJavAmLRv11Do5Ln69nbWNDie1pnqlqgtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559427;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=q57IXXVaP5WYdLkxqUzu/cNGFKCP156VaJ2fg1L+TkE=;
	b=cN1n6z/+kIVJIk+kD2FFHmPqY3ZEoPmZJWNIvrJXqbsSyqDpVVzBLf2M+2y4YDpgZxKB
	 rs+a+HiQi3NayEB4kKkSBmjZ2omw0ZpdjzK4SxYGKorGgjGW/QAqrgpMWyO76eU5kDEgL
	 2X7vK5U9udE231viXB4Lgl6eUfXrWyZFmmdVHnmR9/Yh86oIJPTj/IMXHYgCa1zmMozzX
	 iSXs61WmWoF+HbCZR/jdQTVuxAtAE1wyx10h0IsnANXzrSZxFs/iHK/ew+L2wXPG00/tz
	 JHZLMWh0ZcHNJhcSTFVPnofRS6Ei5Ng0nXEmDsJIe8mXUxB0kHPBOQpX7ybot7q42ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LjPanyHR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RiDerksM;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940CF606A6A5
	for <x86-cpuid@lists.linux.dev>; Fri, 18 Dec 2026 02:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 940CF606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LjPanyHR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RiDerksM
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797559416;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=q57IXXVaP5WYdLkxqUzu/cNGFKCP156VaJ2fg1L+TkE=;
	b=LjPanyHRiDd/2E377beCeTFNdKJ+umpkyi+g6ZXj+qNjbneo2HSvqe1/ZhDP50hqAXG82e
	wqZdHwn3oxFMJIX1Qn+sXZ9hZDweGfk32adr62ChBZGkZn+u+gQEpdNht3tV+OV6e6v2A9
	g5bX6qFrfCqLqLJgaRQi2EIkNpwOLbDlMZpv8ULX2SoY0d+ar/zUEM5GkZo0QWm8ZyZxpL
	xkCVXIvpjYEO4STV4Eq/mdAVwTp2uhMM7KN1Fw3n7M2ErDh1/zXTMfJ3x9sBAyPBtgvSSY
	QZG66bfeWdwCkqVBvIIxa11UTk1k/xquIwMciN8btY9WqsHjNDfkGskMMbSUFg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797559416;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=q57IXXVaP5WYdLkxqUzu/cNGFKCP156VaJ2fg1L+TkE=;
	b=RiDerksMf8Yms8WKAdgYYomMeogZlE9k3Cwg8wK+QYHm4ytnOcixxbse/pMJKHHIIPBmCC
	/oZ7+CaL6eshqCBA==
To: Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>
Cc: Thomas Gleixner <tglx@linutronix.de>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Christian Ludloff <ludloff@gmail.com>,
	John Ogness <john.ogness@linutronix.de>,
	x86@kernel.org,
	x86-cpuid@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>,
	"Ahmed S. Darwish" <darwi@linutronix.de>
Subject: [PATCH v1 00/11] x86/cpuid: Parse CPUID(0x2) and CPUID(0x8000000[0234])
Date: Fri, 18 Dec 2026 03:03:17 +0100
Message-ID: <20261218020328.438216-1-darwi@linutronix.de>
X-Mailing-List: x86-cpuid@lists.linux.dev
List-Id: <x86-cpuid.lists.linux.dev>
List-Post: <mailto:x86-cpuid@lists.linux.dev>
List-Help: <mailto:x86-cpuid+help@lists.linux.dev>
List-Subscribe: <mailto:x86-cpuid+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:x86-cpuid+unsubscribe@lists.linux.dev>
List-Owner: <mailto:x86-cpuid+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

This is part of the CPUID model work:

    https://msgid.link/20260528153923.403473-1-darwi@linutronix.de

I'm cutting that into much smaller pieaces, where each queue parses and
converts one or two leaves.

This series converts CPUID(0x2) and CPUID(0x8000000[0234]).

Patch #2 is new.  The debugfs patch is not for mainline, just testing.

Thanks,

8<-----

Ahmed S. Darwish (11):
  x86/cpuid: Parse CPUID(0x80000000)
  x86/cpu: store_cpu_caps: Snapshot the CPUID table
  x86/cpu: Use parsed CPUID(0x80000000)
  x86/cpuid: Parse CPUID(0x80000002) to CPUID(0x80000004)
  x86/cpu: Use parsed CPUID(0x80000002) to CPUID(0x80000004)
  x86/cpuid: Parse CPUID(0x2)
  x86/cpuid: Introduce parsed CPUID(0x2) API
  x86/cpu: Use parsed CPUID(0x2)
  x86/cacheinfo: Use parsed CPUID(0x2)
  x86/cpuid: Remove direct CPUID(0x2) query helpers
  [testing] x86/cpuid: Introduce a debugfs interface

 arch/x86/include/asm/cpuid/api.h    | 112 +++++++++++-----------------
 arch/x86/include/asm/cpuid/types.h  |   8 ++
 arch/x86/kernel/cpu/Makefile        |   2 +-
 arch/x86/kernel/cpu/cacheinfo.c     |   8 +-
 arch/x86/kernel/cpu/common.c        |  23 +++---
 arch/x86/kernel/cpu/cpuid_debugfs.c | 107 ++++++++++++++++++++++++++
 arch/x86/kernel/cpu/cpuid_parser.c  |  60 ++++++++++++++-
 arch/x86/kernel/cpu/cpuid_parser.h  |   8 ++
 arch/x86/kernel/cpu/intel.c         |   8 +-
 9 files changed, 245 insertions(+), 91 deletions(-)
 create mode 100644 arch/x86/kernel/cpu/cpuid_debugfs.c

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

