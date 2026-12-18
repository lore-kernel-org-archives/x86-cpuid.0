Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559432;
	b=rzE+l2x78xgVSI/g+n5NVGHu7/fvbuISG+p16wAurZNyDV9Y071SwHLrHXoILmG/e6QQ
	 WOcyrz2tKjPeyqqsJFjYuxuUAyjrH7/ppnq5MOODn2WuYlJijNIGZ5jSOIxtXm7E7UYub
	 1uEGDX/dxeFN4HIMkuCgqjw4+YGlLdb78yQO92R++NB+oNgblRpE6g1PFykRTHpxrp+Tt
	 TWXxXUvMR3WAyidkHiNL332jsG994kvyuIRXlU4KAJGyIK8mh6juHB8zvL4JAesusqqDN
	 +QW8Un+sex8oEvzpQ95w4rJ39Glfg7mnynFSpZlcevLQ6WFT3ASy8/RvVRjH0+QvhbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559432;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RmknXehJ/X0WI+xAu0gSOdWP0z45PdatoFp0n3Ogewc=;
	b=WlYSZYNLqAGIHxLmX397Bf6/Qi2ooZZLP9CJZgy6JYMQn3IfSQcyKPXEjfC5DSgc0hGm
	 wDrISwwLzX+JGYKkjG3k67/iZHNZbXAVdQ9FLBILjnne1R+cckjR7zluqQEpCgTYKgnra
	 Z9JzngUo+VRIdMi1qF+F2p1y6VXmJAWvgiEp4bO7rvNZOArdh1a2bFxfJWTV4jEkgwBt9
	 yyrBERT/nMHZ/wd2YMIf0Jh7qX2Pfn4jz+uB4+wLqAmpz6+9J9jHaOqHrBCOBQPpwnOY+
	 eCjJiq35krtmNuLsDrXMd7wYV9iFU5wsIR57awQZ0Zz0BNKLt1sZK12gnMpKmQjj9Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=yG9UdlWK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Pweke7XK;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C591E606A684
	for <x86-cpuid@lists.linux.dev>; Fri, 18 Dec 2026 02:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C591E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=yG9UdlWK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Pweke7XK
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797559419;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RmknXehJ/X0WI+xAu0gSOdWP0z45PdatoFp0n3Ogewc=;
	b=yG9UdlWKM9zBH6vDGh8nkz6RfpSjNQg5aRifBUitI6AmybGFMzG6Jvj+BVQnibL8e52PnP
	oxluflT5lI2HpnQ7CNc+riAYLeYdfsenIWLMJIn0I0GyIrZTt0CNo1CVwc3lRrGMAmLsw6
	bmgtfkNlDj+5awmWYp/vOO7mtdMoAHz6nb/hUOw1Sc/8q9s/4FaTMUJXlSVVFrw82w33eL
	lpAYWqCF72T8GmUf8WG8ht3WtZyJqefplm6VEwOiEVSGVI5dg/0nKFL95ansYIPEjZYibs
	GiC2rG0DNn7AJe8wQQYtPWtY2I6ofpIWs5+4KL4pb/YCaDj/v8lYTzenwyxOnA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797559419;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RmknXehJ/X0WI+xAu0gSOdWP0z45PdatoFp0n3Ogewc=;
	b=Pweke7XKJFQh+UXNbn6zVjK7Ws8rPNV0+tgSh4Llsz8ONqKe90uK7fK5x19yZjIa++AmF/
	r+TeWZxUxONkcfAw==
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
Subject: [PATCH v1 01/11] x86/cpuid: Parse CPUID(0x80000000)
Date: Fri, 18 Dec 2026 03:03:18 +0100
Message-ID: <20261218020328.438216-2-darwi@linutronix.de>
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

Parse CPUID(0x80000000).

Verify the CPUID output since legacy Intel machines without an extended
range just repeat the contents of the highest standard leaf.

Such verification is similar to what is done at x86 kernel/head_32.S and
x86 kernel/cpu/common.c.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
Link: https://patch.msgid.link/d4fcfd91-cc92-4b3c-9dd2-56ecd754cecc@citrix.com
---
 arch/x86/include/asm/cpuid/types.h |  4 ++++
 arch/x86/kernel/cpu/cpuid_parser.c | 20 ++++++++++++++++++++
 arch/x86/kernel/cpu/cpuid_parser.h |  1 +
 3 files changed, 25 insertions(+)

diff --git a/arch/x86/include/asm/cpuid/types.h b/arch/x86/include/asm/cpuid/types.h
index 3d0e611c97ba..c020fb8fed59 100644
--- a/arch/x86/include/asm/cpuid/types.h
+++ b/arch/x86/include/asm/cpuid/types.h
@@ -36,7 +36,10 @@ enum cpuid_regs_idx {
 #define CPUID_RANGE_MAX(idx)	(CPUID_RANGE(idx) + 0xffff)
 
 #define CPUID_BASE_START	0x00000000
+#define CPUID_EXT_START		0x80000000
+
 #define CPUID_BASE_END		CPUID_RANGE_MAX(CPUID_BASE_START)
+#define CPUID_EXT_END		CPUID_RANGE_MAX(CPUID_EXT_START)
 
 /*
  * Types for CPUID(0x2) parsing:
@@ -203,6 +206,7 @@ struct cpuid_leaves {
 	/*		Leaf		Subleaf number (or max number of subleaves) */
 	CPUID_LEAF   (	0x0,		0  );
 	CPUID_LEAF   (	0x1,		0  );
+	CPUID_LEAF   (  0x80000000,	0  );
 };
 
 /*
diff --git a/arch/x86/kernel/cpu/cpuid_parser.c b/arch/x86/kernel/cpu/cpuid_parser.c
index dcf8fffbfb88..75545cbcdabe 100644
--- a/arch/x86/kernel/cpu/cpuid_parser.c
+++ b/arch/x86/kernel/cpu/cpuid_parser.c
@@ -37,6 +37,23 @@ static void cpuid_read_generic(const struct cpuid_parse_entry *e, const struct c
 		cpuid_read_subleaf(e->leaf, e->subleaf + i, regs);
 }
 
+static void cpuid_read_0x80000000(const struct cpuid_parse_entry *e, const struct cpuid_output *output)
+{
+	struct leaf_0x80000000_0 *el0 = (struct leaf_0x80000000_0 *)output->regs;
+
+	cpuid_read_subleaf(e->leaf, e->subleaf, el0);
+
+	/*
+	 * Protect against Intel 32-bit CPUs lacking an extended CPUID range.  A
+	 * CPUID(0x80000000) query on such machines will repeat the output of the
+	 * highest standard CPUID leaf instead.
+	 */
+	if (CPUID_RANGE(el0->max_ext_leaf) != CPUID_EXT_START)
+		return;
+
+	output->info->nr_entries = 1;
+}
+
 /*
  * CPUID parser table:
  */
@@ -51,10 +68,12 @@ static const struct cpuid_parse_entry cpuid_parse_entries[] = {
 
 static unsigned int cpuid_range_max_leaf(const struct cpuid_table *t, unsigned int range)
 {
+	const struct leaf_0x80000000_0 *el0 = __cpuid_table_subleaf(t, 0x80000000, 0);
 	const struct leaf_0x0_0 *l0 = __cpuid_table_subleaf(t, 0x0, 0);
 
 	switch (range) {
 	case CPUID_BASE_START:	return l0  ?  l0->max_std_leaf : 0;
+	case CPUID_EXT_START:	return el0 ? el0->max_ext_leaf : 0;
 	default:		return 0;
 	}
 }
@@ -109,6 +128,7 @@ static void cpuid_fill_table(struct cpuid_table *t, const struct cpuid_parse_ent
 		unsigned int end;
 	} ranges[] = {
 		{ CPUID_BASE_START, CPUID_BASE_END },
+		{ CPUID_EXT_START,  CPUID_EXT_END  },
 	};
 
 	for (unsigned int i = 0; i < ARRAY_SIZE(ranges); i++)
diff --git a/arch/x86/kernel/cpu/cpuid_parser.h b/arch/x86/kernel/cpu/cpuid_parser.h
index 3d8337323958..3e3d8d8f0f87 100644
--- a/arch/x86/kernel/cpu/cpuid_parser.h
+++ b/arch/x86/kernel/cpu/cpuid_parser.h
@@ -116,5 +116,6 @@ struct cpuid_parse_entry {
 	/*			Leaf		Subleaf		Reader function */		\
 	CPUID_PARSE_ENTRY   (	0x0,		0,		generic			),	\
 	CPUID_PARSE_ENTRY   (	0x1,		0,		generic			),	\
+	CPUID_PARSE_ENTRY   (	0x80000000,	0,		0x80000000		),	\
 
 #endif /* _ARCH_X86_CPUID_PARSER_H */
-- 
2.56.1

