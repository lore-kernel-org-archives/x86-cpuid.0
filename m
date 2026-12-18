Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559446;
	b=M/JxEwLG5K+z14OcR4tKsaGbjaOYbXMaSB69eiuTv/Z6sd8beCQuLJgpxW7i20+ir3iI
	 zp/P58cIBnJbAippSAgRENF5mWu9AedYxDaoW1yUVFm2oo42okvm41Mn4w+p/tRXmcnDy
	 QWFq0x6Ky/iC+Ydo9FNNlLNJNF+pbKL207K9OFk5JGz5ummErUgTGpFZtrXhmODEfOZ41
	 ohF7CYl3cO+91/C77Woj+WoyIsY5G1RIFc68KEmi8KykGuF0XQzS/ejAaJ9VCJv2WrhNy
	 PzOgEEUxByY77Zerk9hXu1JR5vQla6a2n6mYJE5sMlmmCUhB2NAoBoA6sbI/s2y4Lwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559446;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0dsU7TLqzUX81G5fOPdz6mKOqvDWLSAK2A+0efmWsB4=;
	b=2OHy11SpykrlW2R2dBf6dCBbwoPsEjVQVRQF3qPbGyrWGbXjnkHDbpsMGNEyL62gOiy7
	 dzuo11KYb08/StYIHdFuUVBiqNzGb1LVtM3XlOoety+UEg0wOG/fg+D7ItzDJorlt9VxB
	 6fZUHCEdeu9vL+e+wdA92fzk+6XmoCLhFq2q2c6I4w8tHUsDK32OXJxFWkjHLVTcQ2nbX
	 hPHadWd0cC9FzSBJ6HX1IMwFtmqUMa9EQc9AwuAJtTSkTHeo+oXd2a7iOKtmuWqwZwdYL
	 2XaelJMoBAXGqJfxpGowoMymU5H7hyNPfJcVfeJ5SqE0MthuKxIYXpsp+HSNU6rYySQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=n6DEy1Hz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BsGCnPVi;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7950606A6A1
	for <x86-cpuid@lists.linux.dev>; Fri, 18 Dec 2026 02:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7950606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=n6DEy1Hz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BsGCnPVi
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797559443;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0dsU7TLqzUX81G5fOPdz6mKOqvDWLSAK2A+0efmWsB4=;
	b=n6DEy1HzjFI5O79wufrjUuJvRtgV9+Si0M3GhDOa3BJNYo2h+cBXHGSPvsb3vCA89kVtoD
	EBNXg4ijTHEDdajU1Tdgz+iPyQbZybzF76Ae1+98bktkUyZT+fBZIpSTZQQv0jIgsRe35V
	jBfn9YVK8ohcOLfKPGVx4c3552ZxuiSeso5zguCGoZ59ubTbnqhsIq9Mwy36YTu1f+g2L1
	GqdxyatJp3LdXi3Ean3tkkTi0E9vWHMzywKnm3ML5HoCWpBtp3wSFW9NgVbqGjZDcd49ey
	TmHeQMaD9D9/VbdhS1Eaz384TahOUhfeMwrh9cj6owZtSo9LZvqvSOEwg/1aKg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797559443;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0dsU7TLqzUX81G5fOPdz6mKOqvDWLSAK2A+0efmWsB4=;
	b=BsGCnPVitYMP89y+mJddEqzwb2FOmhawfdVcqBnMwAFtHDur5zGJUr/qP4/8yaA4OnMZEH
	a3/5Hz0ncM8nvUBA==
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
Subject: [PATCH v1 09/11] x86/cacheinfo: Use parsed CPUID(0x2)
Date: Fri, 18 Dec 2026 03:03:26 +0100
Message-ID: <20261218020328.438216-10-darwi@linutronix.de>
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

For Intel cacheinfo, use parsed CPUID(0x2) instead of a direct CPUID query.

Remove the maximum CPUID level check since the CPUID API's NULL check is
equivalent.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 arch/x86/kernel/cpu/cacheinfo.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kernel/cpu/cacheinfo.c b/arch/x86/kernel/cpu/cacheinfo.c
index 13ed16527905..a38b9911e87b 100644
--- a/arch/x86/kernel/cpu/cacheinfo.c
+++ b/arch/x86/kernel/cpu/cacheinfo.c
@@ -391,14 +391,14 @@ static void intel_cacheinfo_0x2(struct cpuinfo_x86 *c)
 {
 	unsigned int l1i = 0, l1d = 0, l2 = 0, l3 = 0;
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
-	for_each_cpuid_0x2_desc(regs, ptr, desc) {
+	for_each_parsed_cpuid_0x2_desc(regs, ptr, desc) {
 		switch (desc->c_type) {
 		case CACHE_L1_INST:	l1i += desc->c_size; break;
 		case CACHE_L1_DATA:	l1d += desc->c_size; break;
-- 
2.56.1

