Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559431;
	b=YwzNTGGZuMUZIhzqVNB/UzdW6jmxC4xtkUfeM8QdT2yTpz92zpxzYZHefD1WNBITMUaQ
	 ST/IIzrZ5mcrhOuwgMdDbyfNHfX4XrTsNyf0A+Va0cLTf2gdZRLVHSCmLbY9LEfhovqdw
	 OPHl51SFimaZoeY4tPRY9gedwnyBShgdaefLcODBIZ3rHc59f1hcsJyHxfmK1qweGEZHX
	 y/HZqkP36zC0dqgCSJf2Ywgei6OG/MMx0WUOIBe+ejL6wiQoapF44mgna0eMxOpXFEY7g
	 YrR0upVGvka8HJ4bA1jn9Ocwt5mwIVcsTcgwUy2U447joLjw+ncG569e4fu1Qb/k5Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559431;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=96znhGznE4nOlj5BTeRZuVDuz5q2d9S4VfVba/YT+No=;
	b=QRqjQ0KC87+yP/ZSUK20GUR4aalZQcr2m4Bvib6r7WyEkKrwoCKo5HZe1gzZP73zSNBE
	 SXsptZCxUdhRk72gEvKxkuJUMZzRnntan01CEf0Ui4AcrSy0w80Tl0TJgaqOMrZtolAI5
	 ZLs183P9QE1+MOA81oEx/t/UkNSmBkQMfS3irRNfqTofG0LtXa5tHKVRRCb6QUGWf0fPQ
	 kA2r8g2Bgjlgez19xwE+35pl/ivi8zBzgGTuoueX1l2YI+ACwg85NugMV2F5ogOCqF4f5
	 60z1E/oEhMQ0+qr+lAXdib0xWSoa4xChF5KZ91scFx1LzPyX5Jc4lLXPt3538m4hlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RfntkzHv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=k1WG2qO8;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D5A606A6B8
	for <x86-cpuid@lists.linux.dev>; Fri, 18 Dec 2026 02:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D5A606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RfntkzHv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=k1WG2qO8
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797559428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=96znhGznE4nOlj5BTeRZuVDuz5q2d9S4VfVba/YT+No=;
	b=RfntkzHvH/Da1h8tJeFPtBfh3XW9BQZwvGB/tM6K9H0Xe94CY9WIt8BkTxEL7mM24xOVro
	MJCcwOi1pr7MnUea1wNVBrIDhfpQYvtpiLswhQqojPO9F42gX3fXFLVSUn5AKYpZx6I+LZ
	j9HielM6XXsbihHdmhXUDH7JygBXBgqxZ/jmoEG3VswBasFAAfhjJ7QNm+N1+X3DS2chpY
	cjxm5ncGzmTyhCKUKTXys9zt05zNOpozc+pCBNZH0TgDP9UPOjNZ+5+eCzIkVd/zfe0yFn
	1+/mM0LNyRsQQh8bJkex/zKGOi6m8m4ZpLr/RK+O3rmI6b1eezHlk2MAxBKn5Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797559428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=96znhGznE4nOlj5BTeRZuVDuz5q2d9S4VfVba/YT+No=;
	b=k1WG2qO8Y2uJxKatwz2IYI1PCsGPcMI2/dEV1GKRocy9qrXlqKPQZXJL3hjzqYJkGOIEME
	9VKHtx+QzBNQbDAw==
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
Subject: [PATCH v1 04/11] x86/cpuid: Parse CPUID(0x80000002) to CPUID(0x80000004)
Date: Fri, 18 Dec 2026 03:03:21 +0100
Message-ID: <20261218020328.438216-5-darwi@linutronix.de>
In-Reply-To: <20261218020328.438216-1-darwi@linutronix.de>
References: <20261218020328.438216-1-darwi@linutronix.de>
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

Parse CPUID(0x80000002) => CPUID(0x80000004).

This allows converting their call sites to the CPUID API next.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 arch/x86/include/asm/cpuid/types.h | 3 +++
 arch/x86/kernel/cpu/cpuid_parser.h | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/arch/x86/include/asm/cpuid/types.h b/arch/x86/include/asm/cpuid/types.h
index c020fb8fed59..8be2c2ba874a 100644
--- a/arch/x86/include/asm/cpuid/types.h
+++ b/arch/x86/include/asm/cpuid/types.h
@@ -207,6 +207,9 @@ struct cpuid_leaves {
 	CPUID_LEAF   (	0x0,		0  );
 	CPUID_LEAF   (	0x1,		0  );
 	CPUID_LEAF   (  0x80000000,	0  );
+	CPUID_LEAF   (  0x80000002,	0  );
+	CPUID_LEAF   (  0x80000003,	0  );
+	CPUID_LEAF   (  0x80000004,	0  );
 };
 
 /*
diff --git a/arch/x86/kernel/cpu/cpuid_parser.h b/arch/x86/kernel/cpu/cpuid_parser.h
index 3e3d8d8f0f87..bb556e16f9e7 100644
--- a/arch/x86/kernel/cpu/cpuid_parser.h
+++ b/arch/x86/kernel/cpu/cpuid_parser.h
@@ -117,5 +117,8 @@ struct cpuid_parse_entry {
 	CPUID_PARSE_ENTRY   (	0x0,		0,		generic			),	\
 	CPUID_PARSE_ENTRY   (	0x1,		0,		generic			),	\
 	CPUID_PARSE_ENTRY   (	0x80000000,	0,		0x80000000		),	\
+	CPUID_PARSE_ENTRY   (	0x80000002,	0,		generic			),	\
+	CPUID_PARSE_ENTRY   (	0x80000003,	0,		generic			),	\
+	CPUID_PARSE_ENTRY   (	0x80000004,	0,		generic			),	\
 
 #endif /* _ARCH_X86_CPUID_PARSER_H */
-- 
2.56.1

