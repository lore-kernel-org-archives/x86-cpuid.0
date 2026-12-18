Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559432;
	b=HbtBnjspjv8uaTFI8DjS/HjSYa1zDrVRdt+ZdUOYz1WGtoCMfZ6k1kZPEbBA8mZfA6g0
	 FOM8p8ocN65q3syFevDeGG7v5QdydYXuc7Zp2xPJKUCHOV3U4AL1UqoUsg+852PqAQIdQ
	 gAbW0oEdAoz8TOHGvFJGTfp1y+0jMr84p/IfeOJFCFvvM10XVJrwavBSAkub5Qn75XINU
	 fhr5izZmLZidQ4FAClFt1dlJKBG78lL+cndKSUi8BEAkYOP/aS28HEXc37b1XyhpNAw9p
	 zG4PXTM/6tcYuLT5CL7J6NudNNhu/ulzgO5EHudlfY2GgoOuyqYrMb7eIujNjv4EyUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559432;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SSsEyBfLgghd5wTWLRJd0LogfPcOwGHxfXMlt2f6QSc=;
	b=rXgJesHCKwjUxwzin2lu61Fl5ZEVmMeeTO5XEuydcwQxh4QttFu8HefHEnrvZve1XJ4A
	 iPklrDxhSD1EFUOuLneP/YddatlC7fJwcswTmfCOe7vfpwcdMiogHOws4T4ZBFc/TZMz5
	 urOJVqJW+AWT9J5aDg1LBNIUFYE7/CThAlyFZN2nz3B1agdpX/SOoWmXRspfKPJWpeAqt
	 Wo6kyE399gxgoIQpVvic8q/MeMpmocAyyP3q5xBR0A1EXbeUhVsAlSfuzPn/s45KSx9yZ
	 UbgZYEzA5H/SWV22+ytnhUUyKI/Y+X8RBIzPRb0vzxGxBPc5TBRGeWNtaN1d7VcWOZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="i7d/FeZI";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Vye8siyt;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5DE60A2610
	for <x86-cpuid@lists.linux.dev>; Fri, 18 Dec 2026 02:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA5DE60A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=i7d/FeZI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Vye8siyt
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797559424;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SSsEyBfLgghd5wTWLRJd0LogfPcOwGHxfXMlt2f6QSc=;
	b=i7d/FeZIbDaBYj7VQs6xSI3bmCjBdqjwbeGnqGUMJv0M5fy50YLi+gwniQ2ajhlnDfsVsK
	9bQCP4ceJHQpzi3FZEFQreDKXyXTwyPDn66tQZoIaPsaqvfe8757wy+y1eeD+DGHpXgwok
	eZdHHqGVTUTyV9Rx82Q17p7XxTBuyVkAKru8y0O25L8gQkRfB2fHbM5c74TE/DsF5Bbke+
	Lik+JAoUOUL2aybRdxzTTMdjSQuyYP4BZFQ6kKoRwudAgh1V15SCGMgpBe1qQWt4VQwIkP
	hVPdUIKq1nub/VGnLVCjSHWvorUCeNSOQ8z1ZFpVEM9zBQ27DTg4wTvZFN13EQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797559424;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SSsEyBfLgghd5wTWLRJd0LogfPcOwGHxfXMlt2f6QSc=;
	b=Vye8siytpU8tETK4m/a/dYYSMWV0GIgmY8SlC2wlc1cX+VxFKwNgExtloFpEQV521YI/Gt
	ukP+/bDPLb/ENbCw==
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
Subject: [PATCH v1 03/11] x86/cpu: Use parsed CPUID(0x80000000)
Date: Fri, 18 Dec 2026 03:03:20 +0100
Message-ID: <20261218020328.438216-4-darwi@linutronix.de>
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

At early boot, use parsed CPUID(0x80000000) instead of invoking a direct
CPUID query.

Callers can directly use the parsed leaf since the CPUID parser internally
validates if extended CPUID leaves are implemented.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 arch/x86/kernel/cpu/common.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kernel/cpu/common.c b/arch/x86/kernel/cpu/common.c
index ff0535b13f02..23d5fe17f399 100644
--- a/arch/x86/kernel/cpu/common.c
+++ b/arch/x86/kernel/cpu/common.c
@@ -1018,6 +1018,7 @@ static void init_speculation_control(struct cpuinfo_x86 *c)
 
 void get_cpu_cap(struct cpuinfo_x86 *c)
 {
+	const struct leaf_0x80000000_0 *el0 = cpuid_leaf(c, 0x80000000);
 	u32 eax, ebx, ecx, edx;
 
 	/* Intel-defined flags: level 0x00000001 */
@@ -1053,12 +1054,7 @@ void get_cpu_cap(struct cpuinfo_x86 *c)
 		c->x86_capability[CPUID_D_1_EAX] = eax;
 	}
 
-	/*
-	 * Check if extended CPUID leaves are implemented: Max extended
-	 * CPUID leaf must be in the 0x80000001-0x8000ffff range.
-	 */
-	eax = cpuid_eax(0x80000000);
-	c->extended_cpuid_level = ((eax & 0xffff0000) == 0x80000000) ? eax : 0;
+	c->extended_cpuid_level = el0 ? el0->max_ext_leaf : 0;
 
 	if (c->extended_cpuid_level >= 0x80000001) {
 		cpuid(0x80000001, &eax, &ebx, &ecx, &edx);
-- 
2.56.1

