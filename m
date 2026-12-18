Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559440;
	b=a8Ku4R+2JHmd4kye4bLdFeVEI3QtdjebTWXhiPDrGLfguxdq4a91BdtptkwminPzEnAK
	 Ij5fUvGQRS6elnWlGseKXSVxNk1pKgFmYsHMPCzdBDXuUDtzPNOWOVdZNfbeaFqMNDU2x
	 TPSz9DCEwE24DUgCpmPrE8BQWDfusDG+oYoyIKFxV7YOHD4LW13ljI3vv4uednk1/MC2K
	 Yg/Su7GBy12h5C3n0+sfU2g3pOKn6wOn5B6umbZ0xWm7vGAQEfBOUtSYPPnUHZi1UCOM3
	 YNouvj8catRG+THZANzHnBSc55ynj0JXyUQPq89Mfla3RTTfTRgK9CnmP1JeKx6h1OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559440;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1hXF3ze2EUX/JTYVVbcNUZYrlTPaEzPCJeqZ0re9Gss=;
	b=XjYrHlrH1FUWpSBflgzThqrvwcHRXZq0zhWzS9XIkVmh9zOGNwLCEg8y+wrPNG5BLbf+
	 hs35bwWUYxwGMsEpQB6jBJrE4v5A7sGf3INEN2gA1V9776Q6PYI85z3aBroBzB/agTS34
	 +5zv+rCVn+PbFehNwQ61N/+hWeUV+bkwxIeSRunFP9YQ8WqZFhgVvF3HXksZd0lMjlCs8
	 5YzzSz2651/76AZBo9a/c62mVMf2MAKaxvzIPDs2Z7UEHSNfar1Su79lvmPuIdkE2FzFK
	 ifUv94yDKFdODO/GAjUuNWlexZ6tO2B8QAft5ZinbMuuPamHzd8mtNMzMF4dzTLi6mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dm9YHW2L;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BFUZDY6X;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD032606A686
	for <x86-cpuid@lists.linux.dev>; Fri, 18 Dec 2026 02:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD032606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dm9YHW2L;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BFUZDY6X
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797559437;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1hXF3ze2EUX/JTYVVbcNUZYrlTPaEzPCJeqZ0re9Gss=;
	b=dm9YHW2LhrLudklYRm/HgD+E70Slw9VeRFytKsMuG9MQMKZrxX2PG+mrwDnVmw1n2Q63z+
	fTyjy+Skni3woE/D26RIa2WkrWZPKxemVY7iymUgP+1y5COo92RGb+VmvjFxNRinpQ5bKE
	nTheXwrSAKjm0UlIq0n4RBxUuuAQqsJY2nkgfG+YDNlJFYV74UbuifmyUujlYB4Fu0W9jY
	sAf57RrCJWyr+cJ1w+x4Zg8rswIMFgPhiblXR2WkIu/5QWArum8WSo9MMdHWtxkMe2UStq
	mbt6puhR3dnoguOtEdFtf5/IeW9+78sfCxPwm9cQX3d8ILDMC+ZBSNYIX/GM3A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797559437;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1hXF3ze2EUX/JTYVVbcNUZYrlTPaEzPCJeqZ0re9Gss=;
	b=BFUZDY6XNIwCV5QkERYJInyUU/360vrwwD4iExQAUFH9fAfP3wMkj+qTqMlMaVlxXv5JTF
	//jkEX/h7+1VXwAQ==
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
Subject: [PATCH v1 07/11] x86/cpuid: Introduce parsed CPUID(0x2) API
Date: Fri, 18 Dec 2026 03:03:24 +0100
Message-ID: <20261218020328.438216-8-darwi@linutronix.de>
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

Introduce for_each_parsed_cpuid_0x2_desc(), for retrieving parsed
CPUID(0x2) entries as 1-byte descriptors.

This is aimed to replace for_each_cpuid_0x2_desc(), which does direct
CPUID(0x2) queries instead.

Assert that the passed "regs" are the same size as "union leaf_0x2_regs".
Use a size equivalence check, instead of a typeof() check, to give callers
the freedom to either pass a "struct cpuid_regs" pointer or a "struct
leaf_0x2_0" pointer; where both can returned by the parsed CPUID API at
<asm/cpuid/api.h>.  This size comparison matches what other kernel CPUID
APIs do; e.g. cpuid_read() and cpuid_read_subleaf() at <asm/cpuid/api.h>.

Put the size equivalence check inside a GNU statement expression, ({..})
so that it can be placed inside the macro's loop initialization.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 arch/x86/include/asm/cpuid/api.h | 43 ++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/arch/x86/include/asm/cpuid/api.h b/arch/x86/include/asm/cpuid/api.h
index 759b12d94bbf..23a927d39d33 100644
--- a/arch/x86/include/asm/cpuid/api.h
+++ b/arch/x86/include/asm/cpuid/api.h
@@ -529,6 +529,49 @@ static inline bool cpuid_amd_hygon_has_l3_cache(void)
 	__cpuid_table_nr_filled_subleaves(&(_cpuinfo)->cpuid, _leaf, n);	\
 })
 
+/*
+ * Convenience leaf-specific functions (using parsed CPUID data):
+ */
+
+/*
+ * CPUID(0x2)
+ */
+
+/**
+ * for_each_parsed_cpuid_0x2_desc() - Iterator for parsed CPUID(0x2) descriptors
+ * @_regs:   Leaf 0x2 register output, as returned by cpuid_leaf_raw()
+ * @_ptr:  u8 pointer, for macro internal use only
+ * @_desc:  Pointer to parsed descriptor information at each iteration
+ *
+ * Loop over the 1-byte descriptors in the passed CPUID(0x2) output registers
+ * @_regs.  Provide the parsed information for each descriptor through @_desc.
+ *
+ * To handle cache-specific descriptors, switch on @_desc->c_type.  For TLB
+ * descriptors, switch on @_desc->t_type.
+ *
+ * Example usage for cache descriptors::
+ *
+ *	const struct leaf_0x2_table *desc;
+ *	const struct cpuid_regs *regs;
+ *	const u8 *ptr;
+ *
+ *	regs = cpuid_leaf_raw(c, 0x2);
+ *	if (!regs) {
+ *		// Handle error
+ *	}
+ *
+ *	for_each_parsed_cpuid_0x2_desc(regs, ptr, desc) {
+ *		switch (desc->c_type) {
+ *			...
+ *		}
+ *	}
+ */
+#define for_each_parsed_cpuid_0x2_desc(_regs, _ptr, _desc)				\
+	for (({ static_assert(sizeof(*_regs) == sizeof(union leaf_0x2_regs)); }),	\
+	     _ptr = &((const union leaf_0x2_regs *)(_regs))->desc[1];			\
+	     _ptr < &((const union leaf_0x2_regs *)(_regs))->desc[16] && (_desc = &cpuid_0x2_table[*_ptr]);\
+	     _ptr++)
+
 /*
  * CPUID parser exported APIs:
  */
-- 
2.56.1

