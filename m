Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559433;
	b=sl0NMe5c6M5HS3Q74TzOtV68436HJGt/BS8kbPURlgyQJV5vy76egBNC1M9vdgNVPMMl
	 9JXe5negDvl0zNHpuytEsxsBVvFjf01vZR894LpHobccTmxX3yD6nWys3RTv0s4+hqgNt
	 3IRBHnsszV+p4FXn0u4KOHDgZlEvmbIc1qCrOLYIodxfDH6XWCTEoTC7uszEal0o6QjfV
	 btgu3MrYW65T1dqJsJMct6+IigjUXVwTWGFzA7e9nIPFgmoAHTAnAozNGK3o3GNQUDfoH
	 6RNqwPuP389hjb2SZ5LbaGivy4D7bDTceDkllP5vNuWxSfxo74XoATZuHkSrkjg5bzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559433;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wlGbzk1DAXDbnfyNDJFK1C9C5kpqjpAQ+E9rRiT84a0=;
	b=ThJHK0kIXhDTP9JM3Ved/Jwcl7tthjya/aWi70XhFmQwYKOhTmuzok+eBo35EFzAUBYB
	 weTbql951l4oODVA4lRsBCKpV28cdNhpCHQWHK6ywLcMFcMGiQZgb5NfR3QBDueas4lba
	 jGaEgdCh7v2kO+PNc5mt6zx1rs4KZ83hsFXAOtBT+Bqjhhuf2PwvcGimaK/bOl1kv5Vmz
	 I97MUnUn7cIOh7oQ3baTAVNY/CWW4SAKVZ1Pgw8yIpmi4XfGm6FNgLJlqAl8uVNThG8sk
	 OXpMSMqZNJHtWfpJQat+I3+neY7l0wW9agfmO5b1ojC6ZbmjxFHKTWyc8L05DqiEpkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=18DEro89;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=erQGkqRK;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459CF606A69C
	for <x86-cpuid@lists.linux.dev>; Fri, 18 Dec 2026 02:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459CF606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=18DEro89;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=erQGkqRK
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797559431;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wlGbzk1DAXDbnfyNDJFK1C9C5kpqjpAQ+E9rRiT84a0=;
	b=18DEro8911uRYi/iunEg6gmAFL7JOWRb650i40jp+XdmJjsel8bjZeLoZs3zinFpR3Hb0K
	4EsbRcx0682hB+jgSClcQBXw6vQU/8mFKDLlip7YAFii45/tmA7ITP1ndNBxKjnAuKdxKX
	3/3nIDFCgX5nXwbfkzZTVkl/2l3+Xt/woiCrYkvT2nHlEK9g6CwmOC5XywIVR0T7YQpF79
	MlIrByqh+ZOuydks9B+wCzV1SDsCm7gcuYToUh1WcKvWxYYrm22TAFJjgXLuEozV86nkB1
	ETOEzxJDIZeR4RuPaSRE4ym2QcMTtNleD6TDUp8FMrdbJd7P0NN/Gl/PMycgsA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797559431;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wlGbzk1DAXDbnfyNDJFK1C9C5kpqjpAQ+E9rRiT84a0=;
	b=erQGkqRKrmCbw8mGwOgZS1VBJPYxQwPtAB4BSxnRk721+xVXqwpnkUON2Vq4SwoghV3U8m
	I6Ls+n/asV/JkaAQ==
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
Subject: [PATCH v1 05/11] x86/cpu: Use parsed CPUID(0x80000002) to CPUID(0x80000004)
Date: Fri, 18 Dec 2026 03:03:22 +0100
Message-ID: <20261218020328.438216-6-darwi@linutronix.de>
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

For CPU brand string enumeration, use parsed CPUID(0x80000002) to
CPUID(0x80000004) instead of invoking direct CPUID queries.

This centralizes CPUID invocation to the system's CPUID parser.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 arch/x86/kernel/cpu/common.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kernel/cpu/common.c b/arch/x86/kernel/cpu/common.c
index 23d5fe17f399..2d51b11c5cf1 100644
--- a/arch/x86/kernel/cpu/common.c
+++ b/arch/x86/kernel/cpu/common.c
@@ -823,16 +823,18 @@ static const struct cpu_dev *cpu_devs[X86_VENDOR_NUM] = {};
 
 static void get_model_name(struct cpuinfo_x86 *c)
 {
-	unsigned int *v;
+	const struct leaf_0x80000002_0 *l2 = cpuid_leaf(c, 0x80000002);
+	const struct leaf_0x80000003_0 *l3 = cpuid_leaf(c, 0x80000003);
+	const struct leaf_0x80000004_0 *l4 = cpuid_leaf(c, 0x80000004);
 	char *p, *q, *s;
 
-	if (c->extended_cpuid_level < 0x80000004)
+	if (!l2 || !l3 || !l4)
 		return;
 
-	v = (unsigned int *)c->x86_model_id;
-	cpuid(0x80000002, &v[0], &v[1], &v[2], &v[3]);
-	cpuid(0x80000003, &v[4], &v[5], &v[6], &v[7]);
-	cpuid(0x80000004, &v[8], &v[9], &v[10], &v[11]);
+	*(struct leaf_0x80000002_0 *)&c->x86_model_id[0]  = *l2;
+	*(struct leaf_0x80000003_0 *)&c->x86_model_id[16] = *l3;
+	*(struct leaf_0x80000004_0 *)&c->x86_model_id[32] = *l4;
+
 	c->x86_model_id[48] = 0;
 
 	/* Trim whitespace */
-- 
2.56.1

