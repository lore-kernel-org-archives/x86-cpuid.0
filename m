Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559452;
	b=ip2Pct+uk2kYQfkVk3GwiuxNDZRtfnI/W8sqVZbdLQ/gKa/yljYoWcHeng5O6TPd/NPL
	 9GXAULKw7Pf5C2oJvfMuuV2CMC804085tD9ZhbcL69VFJZ/s2fxstloGouhC20f3Cb9TA
	 tFb4vRsjIjBe35VwwAhcmH0EkhjSJXzHhNryozlDxhdkQ4Pb3IhuwDCnJl5UH0bcxAdsb
	 Vv76gWq3Pk9FtPnem/F4KwTWcBGOVAQiUoQ8GHKSpath+nwoZy1sO5DvOcgerIqn6To5F
	 tjgeQA2mM50idYvFjIGlQHtsHtEjC2A92c/d+Jdn64tJpmONISzp72136I4cdJJJucQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559452;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c4+LfOPipw3/1UjrbryuKOe+dqQaQJCmhMDMJ3dSkfA=;
	b=GsycOflOPBk8g4WTUgRlzCyXWw2h+RZjySVAhskdGGQD17ykQmngPiyNb6wqnbBJ3Ecg
	 qjf23ZcWzv0nTJuqZf/MwqPYQ2DoVbQyY0IWsDv9XmnhmMbSx3VCcfCi33VBq9GzglT/3
	 9Vh+nke/4tqdQlYN4vqQWOS/Lr5TJ5WefnXalFBI1GneAes1WWqzIc0zJ2mALXFd2TD1q
	 VG4ISpZgXbjd+Jg9u+XGAR+7rEIPayRCyFiZln2FZaGIO+sUfBS2aeA+KQbF8yEKm93j8
	 0yZ9n8rD4RzhPeDxWrggR/8QKNSdWq4r+uDalIclAaXkLCZQgdAv5B+kFHexPrdJJBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vUBq8hzR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QHjo+9xt;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E631606A6AF
	for <x86-cpuid@lists.linux.dev>; Fri, 18 Dec 2026 02:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E631606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vUBq8hzR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QHjo+9xt
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797559440;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=c4+LfOPipw3/1UjrbryuKOe+dqQaQJCmhMDMJ3dSkfA=;
	b=vUBq8hzRqFHA1Ww3usSGQp7LTY57wXmwcyhKzaecQ3YUHKSUy9RAHRTbLMWTVKDi73X3xy
	mUs6l7wG+Rhp6z2AOKQrMsUJnTBr0lESi8WqnV5DVLX6zSlGct9tZUsHmgv5Zw9pihkqeN
	jFEe5SfJ4G/RDQiP//WPxyVu/di9Yej10f7PaI0BnkV82YWfg5Yw+qVcFNXbBuW7bsek9i
	oqTYchl7nlt42u9QfRyx72j3ca7Km9NHeNbQvB2nN5Zlnj9M/s+TTc57gInFr/UpA9HUq2
	RMXMACv7ImBrnr1wE8EWOPwpKyvF7QgW574/cUQXcpJiRR28UyMQELt2M0tUIg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797559440;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=c4+LfOPipw3/1UjrbryuKOe+dqQaQJCmhMDMJ3dSkfA=;
	b=QHjo+9xtgwS8CI8e7azIyzR7FrURX1Xn6m9+fYSHNVTVnWImPRuaazSqM78lt+Lfn38tW3
	gK0hTYyPQK9wPuBQ==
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
Subject: [PATCH v1 08/11] x86/cpu: Use parsed CPUID(0x2)
Date: Fri, 18 Dec 2026 03:03:25 +0100
Message-ID: <20261218020328.438216-9-darwi@linutronix.de>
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

For Intel TLB detection, use parsed CPUID(0x2) instead of a direct CPUID
query.

Remove the maximum CPUID level check since the CPUID API's NULL check is
equivalent.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 arch/x86/kernel/cpu/intel.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kernel/cpu/intel.c b/arch/x86/kernel/cpu/intel.c
index 4297ceb2cb24..53e1feb18987 100644
--- a/arch/x86/kernel/cpu/intel.c
+++ b/arch/x86/kernel/cpu/intel.c
@@ -735,14 +735,14 @@ static void intel_tlb_lookup(const struct leaf_0x2_table *desc)
 static void intel_detect_tlb(struct cpuinfo_x86 *c)
 {
 	const struct leaf_0x2_table *desc;
-	union leaf_0x2_regs regs;
-	u8 *ptr;
+	const struct cpuid_regs *regs;
+	const u8 *ptr;
 
-	if (c->cpuid_level < 2)
+	regs = cpuid_leaf_raw(c, 0x2);
+	if (!regs)
 		return;
 
-	cpuid_leaf_0x2(&regs);
-	for_each_cpuid_0x2_desc(regs, ptr, desc)
+	for_each_parsed_cpuid_0x2_desc(regs, ptr, desc)
 		intel_tlb_lookup(desc);
 }
 
-- 
2.56.1

