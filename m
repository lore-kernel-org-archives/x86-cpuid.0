Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559453;
	b=hSuSHzOR1YvbshB4lS+UzRNknMLU561kE2bs+B2RBcjks6PEZO1+7Orgp/QjfNpePbba
	 t8XZ8tMY9mgTx4EJKCdHquDoiP6Td3EqpYNNS63Szi7fjytrZuuy6R0xLURm+TEV/+yZY
	 kaD2qpAnmuVF/03tGfz9NA5+GA45SMVV5mhg78fOsAv1orvQOlPKr0ttmuRB6lW5pQJlf
	 ysHMuVWOXOLAfIzrkrXnw1ZeIQqHgzB7k8xgtvZ0Vw8hK+9tsqReufcrAeiIuLve0o/ZJ
	 sNpBCj/+r0Lro0xTGFtp5pQ11Wp7Hc0MEwcdBY447lYzzoF6pTVDMAGPJongsQKKYOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559453;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x+izTQ9mR9sU5ALV857cYwRJ4gou+se6Cr93M2q4JSE=;
	b=Tt5QURkjPRUzwM+Da+uzBFziigIx7uWzkiCMnE7jMDIljh8iHDGDsCuuDHeSoWOyEtZU
	 TVIUVV+jeUDs42hY2bW/WETBUy9X7tEPaHgEkF8u+hjlOFaH9qa2mUSYFS6pTLJDIKLo/
	 tPMwoKO+pJXsjGOigNqkZ93ZvRHXgl+dLEliqR6gmToekIm3l2yjCflGwMIwuAT55sM+m
	 2JLZKrLQRgeHAyY5r7nQIbS/O6e4ffFQZDR4tnR3Hha8CmgX14EhbE4PHYyQLN0A3OHuB
	 uewbmFNUX8nBv2qOkM1XoipFM3fUcGrGFEosQm5FgIMVuUirO9wv7aYCaVKBGBVB77g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qXDdh4h3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tRfyucIi;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22E2606A33A
	for <x86-cpuid@lists.linux.dev>; Fri, 18 Dec 2026 02:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F22E2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qXDdh4h3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tRfyucIi
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797559449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x+izTQ9mR9sU5ALV857cYwRJ4gou+se6Cr93M2q4JSE=;
	b=qXDdh4h3oHMe3U83ZIkzVUJXH7Y7pLnc66uZnoAwb5WmKrAe8cKMi4VOmeG40Ci/ye7y/j
	hqmV0tCa/2JoQ5RkuI/27i6hFSqyilLpvWtwIXs2yk0zOPvkHBQ6qOT1gRF9ek8OVVgYk8
	u3/oKClXiPOsjRIkuOjba2xIwMyMPjKt81IVzTZGGTm7phZKFgX6nI4U4EbTQgImMEKyqr
	gd64o+xvN7w6J8oVdq3gwb3vklfWEXz3S9/peE4QmShPSFLmDADrAuQkTfkCpQOVZfwhWE
	opogM75GXAsxFA3DDsJKMqvfxtAXC4MeIEOXlCgCnjXnE6rwdtnsuj/Ds98KFA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797559449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x+izTQ9mR9sU5ALV857cYwRJ4gou+se6Cr93M2q4JSE=;
	b=tRfyucIiVevIMqnry6wNMWZaoMQ8RK8Q9Fx2fJ9GImCjKhN8Qx63WYeevg0yVVdVSG5AeG
	jqgD0biTVyn6fKBw==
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
Subject: [PATCH v1 11/11] [testing] x86/cpuid: Introduce a debugfs interface
Date: Fri, 18 Dec 2026 03:03:28 +0100
Message-ID: <20261218020328.438216-12-darwi@linutronix.de>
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

Introduce the debugfs files "x86/cpuid/[0-ncpus]" to dump each CPU's cached
CPUID table.  For each cached leaf/subleaf, invoke the CPUID instruction on
the target CPU and compare the hardware result against its cached values.

Mark any mismatched cached CPUID output value with an asterisk.

Note, expose the parser table and its entry count via "cpuid_parser.h" so
the debugfs code can traverse and dump parsed CPUID data.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 arch/x86/kernel/cpu/Makefile        |   2 +-
 arch/x86/kernel/cpu/cpuid_debugfs.c | 107 ++++++++++++++++++++++++++++
 arch/x86/kernel/cpu/cpuid_parser.c  |   4 +-
 arch/x86/kernel/cpu/cpuid_parser.h  |   3 +
 4 files changed, 114 insertions(+), 2 deletions(-)
 create mode 100644 arch/x86/kernel/cpu/cpuid_debugfs.c

diff --git a/arch/x86/kernel/cpu/Makefile b/arch/x86/kernel/cpu/Makefile
index 5b1070ec85d9..36c540818e74 100644
--- a/arch/x86/kernel/cpu/Makefile
+++ b/arch/x86/kernel/cpu/Makefile
@@ -61,7 +61,7 @@ obj-$(CONFIG_HYPERVISOR_GUEST)		+= vmware.o hypervisor.o mshyperv.o
 obj-$(CONFIG_BHYVE_GUEST)		+= bhyve.o
 obj-$(CONFIG_ACRN_GUEST)		+= acrn.o
 
-obj-$(CONFIG_DEBUG_FS)			+= debugfs.o
+obj-$(CONFIG_DEBUG_FS)			+= debugfs.o cpuid_debugfs.o
 
 obj-$(CONFIG_X86_BUS_LOCK_DETECT)	+= bus_lock.o
 
diff --git a/arch/x86/kernel/cpu/cpuid_debugfs.c b/arch/x86/kernel/cpu/cpuid_debugfs.c
new file mode 100644
index 000000000000..33bb99f15e46
--- /dev/null
+++ b/arch/x86/kernel/cpu/cpuid_debugfs.c
@@ -0,0 +1,107 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * CPUID parser debugfs entries: x86/cpuid/[0-ncpus]
+ *
+ * Dump each CPU's cached CPUID table and compare its values against current
+ * CPUID output on that CPU.  Mark changed entries with an asterisk.
+ */
+
+#include <linux/debugfs.h>
+#include <linux/init.h>
+#include <linux/smp.h>
+#include <linux/types.h>
+
+#include <asm/cpuid/api.h>
+#include <asm/percpu.h>
+#include <asm/processor.h>
+
+#include "cpuid_parser.h"
+
+static void cpuid_this_cpu(void *info)
+{
+	struct cpuid_regs *regs = info;
+
+	__cpuid(&regs->eax, &regs->ebx, &regs->ecx, &regs->edx);
+}
+
+static void
+cpuid_show_leaf(struct seq_file *m, uintptr_t cpu_id, const struct cpuid_parse_entry *entry,
+		const struct leaf_parse_info *info, const struct cpuid_regs *cached)
+{
+	for (int j = 0; j < info->nr_entries; j++) {
+		u32 subleaf = entry->subleaf + j;
+		struct cpuid_regs regs = {
+			.eax = entry->leaf,
+			.ecx = subleaf,
+		};
+		int ret;
+
+		seq_printf(m, "Leaf 0x%08x, subleaf %u:\n", entry->leaf, subleaf);
+
+		ret = smp_call_function_single(cpu_id, cpuid_this_cpu, &regs, true);
+		if (ret) {
+			seq_printf(m, "Failed to invoke CPUID on CPU %lu: %d\n\n", cpu_id, ret);
+			continue;
+		}
+
+		seq_printf(m, "  cached:   %cEAX=0x%08x   %cEBX=0x%08x   %cECX=0x%08x   %cEDX=0x%08x\n",
+			   cached[j].eax == regs.eax ? ' ' : '*', cached[j].eax,
+			   cached[j].ebx == regs.ebx ? ' ' : '*', cached[j].ebx,
+			   cached[j].ecx == regs.ecx ? ' ' : '*', cached[j].ecx,
+			   cached[j].edx == regs.edx ? ' ' : '*', cached[j].edx);
+		seq_printf(m, "  actual:    EAX=0x%08x    EBX=0x%08x    ECX=0x%08x    EDX=0x%08x\n",
+			   regs.eax, regs.ebx, regs.ecx, regs.edx);
+	}
+}
+
+static void __cpuid_debug_show(struct seq_file *m, uintptr_t cpu_id,
+			       const struct cpuid_parse_entry *entry, int nr_entries)
+{
+	const struct cpuinfo_x86 *c = per_cpu_ptr(&cpu_info, cpu_id);
+	const struct cpuid_table *t = &c->cpuid;
+
+	for (int i = 0; i < nr_entries; i++, entry++) {
+		const struct leaf_parse_info *qi = cpuid_table_info_p(t, entry->info_offs);
+		const struct cpuid_regs *qr = cpuid_table_regs_p(t, entry->regs_offs);
+
+		cpuid_show_leaf(m, cpu_id, entry, qi, qr);
+	}
+}
+
+static int cpuid_debug_show(struct seq_file *m, void *p)
+{
+	uintptr_t cpu_id = (uintptr_t)m->private;
+
+	__cpuid_debug_show(m, cpu_id, cpuid_parse_entries, cpuid_nentries);
+
+	return 0;
+}
+
+static int cpuid_debug_open(struct inode *inode, struct file *file)
+{
+	return single_open(file, cpuid_debug_show, inode->i_private);
+}
+
+static const struct file_operations cpuid_ops = {
+	.open		= cpuid_debug_open,
+	.read		= seq_read,
+	.llseek		= seq_lseek,
+	.release	= single_release,
+};
+
+static __init int cpuid_init_debugfs(void)
+{
+	struct dentry *dir;
+	char cpu_name[24];
+	uintptr_t cpu_id;
+
+	dir = debugfs_create_dir("cpuid", arch_debugfs_dir);
+
+	for_each_possible_cpu(cpu_id) {
+		scnprintf(cpu_name, sizeof(cpu_name), "%lu", cpu_id);
+		debugfs_create_file(cpu_name, 0444, dir, (void *)cpu_id, &cpuid_ops);
+	}
+
+	return 0;
+}
+late_initcall(cpuid_init_debugfs);
diff --git a/arch/x86/kernel/cpu/cpuid_parser.c b/arch/x86/kernel/cpu/cpuid_parser.c
index 5086c4e4c9d7..595f592c6a51 100644
--- a/arch/x86/kernel/cpu/cpuid_parser.c
+++ b/arch/x86/kernel/cpu/cpuid_parser.c
@@ -94,10 +94,12 @@ static void cpuid_read_0x80000000(const struct cpuid_parse_entry *e, const struc
  * CPUID parser table:
  */
 
-static const struct cpuid_parse_entry cpuid_parse_entries[] = {
+const struct cpuid_parse_entry cpuid_parse_entries[] = {
 	CPUID_PARSE_ENTRIES
 };
 
+const unsigned int cpuid_nentries = ARRAY_SIZE(cpuid_parse_entries);
+
 /*
  * Leaf-independent parser code:
  */
diff --git a/arch/x86/kernel/cpu/cpuid_parser.h b/arch/x86/kernel/cpu/cpuid_parser.h
index 3ad99afa2525..d64cc4005a91 100644
--- a/arch/x86/kernel/cpu/cpuid_parser.h
+++ b/arch/x86/kernel/cpu/cpuid_parser.h
@@ -122,4 +122,7 @@ struct cpuid_parse_entry {
 	CPUID_PARSE_ENTRY   (	0x80000003,	0,		generic			),	\
 	CPUID_PARSE_ENTRY   (	0x80000004,	0,		generic			),	\
 
+extern const struct cpuid_parse_entry cpuid_parse_entries[];
+extern const unsigned int cpuid_nentries;
+
 #endif /* _ARCH_X86_CPUID_PARSER_H */
-- 
2.56.1

