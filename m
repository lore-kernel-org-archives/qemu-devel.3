Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3C5606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 23:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=XNfy70z4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRV5-0006kr-0u; Wed, 09 Dec 2026 18:55:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dg@treblig.org>)
 id 1xbRV3-0006jQ-8J; Wed, 09 Dec 2026 18:55:05 -0500
Received: from mx.treblig.org ([2a00:1098:5b::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dg@treblig.org>)
 id 1xbRV0-0006zU-RG; Wed, 09 Dec 2026 18:55:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
 ; s=bytemarkmx;
 h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
 :Subject; bh=l/MGaDZD4nPKijD99sGRAJcHYfdc6FojE+3Gr+biXX0=; b=XNfy70z4/HZDXmBV
 H5/V0cHQaiPdC+OceoYMd0CjmW8vZvAaqlzRc+Q50K4b9zm8bFHTzSxo5xIW8Bn78pwR/xfJthOAa
 35vdskfZsViKecMxAPXgfPnOGCZFt5uaiv0+fuLrji+qaTOA7dv8rRkis8tRiD5trmXb3GANz+1Aj
 virrH2J3INBXra1wAeYMVOhX6/kYHfxBwh+Tjmc9hItO0X5NrCLibSNjnIKjFr5Maogaj7ktTMMLf
 OYmAcJLFp8sNTV6iN6kn/eKH86eqMw6yO6jdYGveEgylJJiKPVXosNknqW2+7lcwgAF/sAPRgzpyH
 l9MLYtEMRfZ9VkdQxw==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
 (envelope-from <dg@treblig.org>) id 1xbRUg-00000001Awn-0tj7;
 Wed, 09 Dec 2026 23:54:42 +0000
Date: Wed, 9 Dec 2026 23:54:42 +0000
From: "Dr. David Alan Gilbert" <dave@treblig.org>
To: =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>
Cc: qemu-devel@nongnu.org,
 Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, Peter Maydell <peter.maydell@linaro.org>,
 Chinmay Rath <rathc@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Max Filippov <jcmvbkbc@gmail.com>, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <laurent@vivier.eu>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Artyom Tarasenko <atar4qemu@gmail.com>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Warner Losh <imp@bsdimp.com>, Kyle Evans <kevans@freebsd.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>
Subject: Re: [PATCH v4 17/17] tests/qtest/test-hmp: check HMP register
 expressions
Message-ID: <axnqQi-qTP6PK6GH@gallifrey>
References: <20261209-query-reg-v4-0-ede1d5c5856c@redhat.com>
 <20261209-query-reg-v4-17-ede1d5c5856c@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-query-reg-v4-17-ede1d5c5856c@redhat.com>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.121+deb13-amd64 (x86_64)
X-Uptime: 23:53:56 up 2 days, 11:26, 4 users, load average: 0.21, 0.13, 0.05
User-Agent: Mutt/2.2.13 (2024-03-09)
Received-SPF: pass client-ip=2a00:1098:5b::1; envelope-from=dg@treblig.org;
 helo=mx.treblig.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Marc-André Lureau (marcandre.lureau@redhat.com) wrote:
> HMP "p $reg" now resolves registers through the gdbstub, but the test
> only checked that a few "p $pc + 8" variants did not crash, never that
> the register was actually found.
> 
> Add a per-target table of registers that must resolve on every machine
> of the target: the program counter, a general purpose register, and the
> registers exposed through gdbstub internal features (x86 segment and
> system registers, m68k and sparc64 system registers, RISC-V aliases).
> Targets without named gdbstub registers (hppa, mips, sh4, tricore,
> xtensa) get an empty entry and are expected to reject "p $pc", so the
> table gets updated when they gain names. Also check that an unknown
> register is rejected. Machines without a CPU, such as "none" or
> "x-remote", are skipped.
> 
> Also check that expression arithmetic works, both on constants and on
> registers.
> 
> The ad-hoc "p $eip/$pc/$pswa/$rip + 8" commands are dropped, as they
> are covered by the new checks.
> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>

Oh that seems quite comprehensive (probably more than needed!).

Reviewed-by: Dr. David Alan Gilbert <dave@treblig.org>

> ---
>  tests/qtest/test-hmp.c | 145 +++++++++++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 140 insertions(+), 5 deletions(-)
> 
> diff --git a/tests/qtest/test-hmp.c b/tests/qtest/test-hmp.c
> index c87230735087..30b6a422a49a 100644
> --- a/tests/qtest/test-hmp.c
> +++ b/tests/qtest/test-hmp.c
> @@ -16,6 +16,8 @@
>  
>  #include "qemu/osdep.h"
>  #include "libqtest.h"
> +#include "qobject/qdict.h"
> +#include "qobject/qlist.h"
>  
>  static int verbose;
>  
> @@ -58,11 +60,6 @@ static const char *hmp_cmds[] = {
>      "object_del mem1",
>      "one-insn-per-tb on",
>      "pmemsave 0 4096 \"/dev/null\"",
> -    /* Targets name the program counter differently. */
> -    "p $eip + 8",
> -    "p $pc + 8",
> -    "p $pswa + 8",
> -    "p $rip + 8",
>      "qom-list /",
>      "qom-set /machine initrd test",
>      "qom-get /machine initrd",
> @@ -76,6 +73,57 @@ static const char *hmp_cmds[] = {
>      NULL
>  };
>  
> +typedef struct HmpArchRegs {
> +    const char *arch;
> +    const char *regs[6];
> +} HmpArchRegs;
> +
> +/*
> + * Registers that "p $reg" must resolve on every machine of the target.
> + * An empty list means the target has no named gdbstub registers.
> + */
> +static const HmpArchRegs hmp_arch_regs[] = {
> +    { "aarch64",     { "pc", "sp" } },
> +    { "alpha",       { "pc", "sp" } },
> +    { "arm",         { "pc", "sp", "r1" } },
> +    { "avr",         { "pc", "sp", "r1" } },
> +    { "hexagon",     { "pc", "r01" } },
> +    { "hppa",        { } },
> +    { "i386",        { "eip", "cs.limit", "gdt.base", "ftw" } },
> +    { "loongarch64", { "pc", "r1" } },
> +    { "m68k",        { "pc", "d1", "ssp", "srp" } },
> +    { "microblaze",  { "rpc", "r1" } },
> +    { "mips",        { } },
> +    { "mipsel",      { } },
> +    { "mips64",      { } },
> +    { "mips64el",    { } },
> +    { "or1k",        { "npc", "r1" } },
> +    { "ppc",         { "pc", "r1" } },
> +    { "ppc64",       { "pc", "r1" } },
> +    { "riscv32",     { "pc", "x1", "s0", "x0h" } },
> +    { "riscv64",     { "pc", "x1", "s0", "x0h" } },
> +    { "rx",          { "pc", "r1" } },
> +    { "s390x",       { "pswa", "r1" } },
> +    { "sh4",         { } },
> +    { "sh4eb",       { } },
> +    { "sparc",       { "pc", "npc", "sp" } },
> +    { "sparc64",     { "pc", "sp", "pstate", "asi" } },
> +    { "tricore",     { } },
> +    { "x86_64",      { "rip", "cs.limit", "gdt.base", "ftw" } },
> +    { "xtensa",      { } },
> +    { "xtensaeb",    { } },
> +};
> +
> +static const HmpArchRegs *hmp_test_registers(const char *arch)
> +{
> +    for (int i = 0; i < ARRAY_SIZE(hmp_arch_regs); i++) {
> +        if (!strcmp(arch, hmp_arch_regs[i].arch)) {
> +            return &hmp_arch_regs[i];
> +        }
> +    }
> +    return NULL;
> +}
> +
>  /* Run through the list of pre-defined commands */
>  static void test_commands(QTestState *qts)
>  {
> @@ -125,6 +173,91 @@ static void test_info_commands(QTestState *qts)
>      g_free(info_buf);
>  }
>  
> +static uint64_t hmp_print(QTestState *qts, const char *expr)
> +{
> +    g_autofree char *response = qtest_hmp(qts, "p /x %s", expr);
> +    char *end;
> +    uint64_t val;
> +
> +    if (verbose) {
> +        fprintf(stderr,
> +                "\tprint HMP expression: %s\n"
> +                "\tresult              : %s\n",
> +                expr, response);
> +    }
> +
> +    g_strstrip(response);
> +    g_assert_null(strstr(response, "unknown register"));
> +    g_assert_true(g_str_has_prefix(response, "0x"));
> +    val = g_ascii_strtoull(response, &end, 16);
> +    g_assert_cmpstr(end, ==, "");
> +
> +    return val;
> +}
> +
> +static void check_hmp_register(QTestState *qts, const char *name)
> +{
> +    g_autofree char *reg = g_strdup_printf("$%s", name);
> +    g_autofree char *add = g_strdup_printf("$%s + 8", name);
> +    g_autofree char *sub = g_strdup_printf("$%s - $%s", name, name);
> +    uint64_t val = hmp_print(qts, reg);
> +
> +    g_assert_cmphex(hmp_print(qts, add), ==, val + 8);
> +    g_assert_cmphex(hmp_print(qts, sub), ==, 0);
> +}
> +
> +static void test_hmp_expressions(QTestState *qts)
> +{
> +    g_autofree char *response = NULL;
> +
> +    g_assert_cmphex(hmp_print(qts, "1 + 2 * 3"), ==, 7);
> +    g_assert_cmphex(hmp_print(qts, "(1 + 2) * 3"), ==, 9);
> +    g_assert_cmphex(hmp_print(qts, "0x100 - 1"), ==, 0xff);
> +    g_assert_cmphex(hmp_print(qts, "7 % 4"), ==, 3);
> +    g_assert_cmphex(hmp_print(qts, "0xff & ~0xf"), ==, 0xf0);
> +    g_assert_cmphex(hmp_print(qts, "-1"), ==, UINT64_MAX);
> +    /* Unlike C, & | ^ bind tighter than + - */
> +    g_assert_cmphex(hmp_print(qts, "2 + 3 | 4"), ==, 9);
> +
> +    response = qtest_hmp(qts, "p 1 / 0");
> +    g_assert_nonnull(strstr(response, "division by zero"));
> +}
> +
> +static bool machine_has_cpu(QTestState *qts)
> +{
> +    QDict *resp = qtest_qmp(qts, "{ 'execute': 'query-cpus-fast' }");
> +    bool ret = !qlist_empty(qdict_get_qlist(resp, "return"));
> +
> +    qobject_unref(resp);
> +    return ret;
> +}
> +
> +static void test_hmp_registers(QTestState *qts)
> +{
> +    const HmpArchRegs *ar = hmp_test_registers(qtest_get_arch());
> +    g_autofree char *response = NULL;
> +    g_autofree char *pc_response = NULL;
> +
> +    g_assert_nonnull(ar);
> +    if (!machine_has_cpu(qts)) {
> +        return;
> +    }
> +
> +    for (int i = 0; i < ARRAY_SIZE(ar->regs) && ar->regs[i]; i++) {
> +        check_hmp_register(qts, ar->regs[i]);
> +    }
> +
> +    /* An unknown name must be rejected without crashing QEMU. */
> +    response = qtest_hmp(qts, "p $unknown_register");
> +    g_assert_nonnull(strstr(response, "unknown register"));
> +
> +    /* Catch targets that gain named registers, so the table gets updated. */
> +    if (!ar->regs[0]) {
> +        pc_response = qtest_hmp(qts, "p $pc");
> +        g_assert_nonnull(strstr(pc_response, "unknown register"));
> +    }
> +}
> +
>  static void test_machine(gconstpointer data)
>  {
>      const char *machine = data;
> @@ -136,6 +269,8 @@ static void test_machine(gconstpointer data)
>  
>      test_info_commands(qts);
>      test_commands(qts);
> +    test_hmp_expressions(qts);
> +    test_hmp_registers(qts);
>  
>      qtest_quit(qts);
>      g_free(args);
> 
> -- 
> 2.56.1.663.g77904e546de3
> 
> 
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/

