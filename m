Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E5E606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=yAkU9yKp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY0F0-0007eM-Fr; Mon, 30 Nov 2026 07:12:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xY0Ew-0007cT-Fu
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:12:14 -0500
Received: from pv-2001e-snip6-11.eps.apple.com ([2a01:b747:3003:200::33]
 helo=outbound.pv.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xY0Eq-0005h1-5B
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:12:12 -0500
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-1a-100-percent-5 (Postfix) with ESMTPS id
 2669418009B9; Mon, 30 Nov 2026 12:11:54 +0000 (UTC)
X-ICL-RepId: 01a22c5e-693a-7a03-9db6-d2ba011d882b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796040725; x=1827576725;
 bh=EoDdXKd+67u5bJYJChlLP3pNXxtW8MXgUKuf5e2iWeQ=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=yAkU9yKpN/OWih02xrriutEkLJITOemfkHCgeUhh/MbPsE3i/Xk6JVBT/m9EW+peFaKPKqzEzcjXug8I79yFKtIH9++mUCq+p9q+RBdOfj1pcXU9ND40eMXrUWXai1Ofr5rQLA0/LD1r5Msymm4UEma6hnxu/6EphaGetxcio4EN5jvNSuK3g9y6v2f5WrOuQjxpnXtu/gJRHYh0R5nzmJioPGQQmL+DUDrLlCDG/iVT+adTPKRTTdATj7cT2fImXT5AoI6TtbQ+YmBPNplkjyIDdELWXYhorkF13ort/GEb2dtJJF9zwnUMsrKdxENevP15oHnDx2/mohE4jTWDkg==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.192.29])
 by p00-icloudmta-asmtp-us-west-1a-100-percent-5 (Postfix) with ESMTPSA id
 8CBB718009B3; Mon, 30 Nov 2026 12:11:51 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH for-12.0 v3 5/5] target/hexagon: dump vector and sys regs
 in cores
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261129171509.686114-6-brian.cain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:11:39 +0100
Cc: qemu-devel@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?utf-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Ani Sinha <anisinha@redhat.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>
Content-Transfer-Encoding: quoted-printable
Message-Id: <4703DCE1-1720-4DE4-99B5-E211AE49DD9C@unpredictable.fr>
References: <20261129171509.686114-1-brian.cain@oss.qualcomm.com>
 <20261129171509.686114-6-brian.cain@oss.qualcomm.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Authority-Info-Out: v=2.4 cv=TYUDJhQh c=1 sm=1 tr=0 ts=6b0d680d
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=RwuFXZ2R_MmAvR3-S1nW:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=6lBc9jJAC82tlB1mxF4A:9
 a=bwWO-c5QI112DHCc:21 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX0DVtBj+LuXWN
 Pw60ba573IRtUMHx8sYkoncKwOauycCRTXNZzpWLwbFvI6iUHGuQPi+N/a3wlHrIv+ZY9+5dPxA
 59KB3hzy8ShQzSE0/WVErwk7wb9oOSc=
X-Proofpoint-GUID: bGw6gJ3RMr3sUe2L_Cpli3yfmuT-QMqP
X-Proofpoint-ORIG-GUID: bGw6gJ3RMr3sUe2L_Cpli3yfmuT-QMqP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX5RnySg+zdJTe
 nrwe0aJDLm71LfqCYPgyB8IlJueMFXjAd0Ofb+8x+6pg7ItUtAG3stx++Q95gPjM9E/eNEsVsK1
 wvR+Cu0TqPwCPDPJ2cfr5sCLxNWlPXZVLbgrXafkgEuhel/8EXdSepo1x+nkfM1l0Qquv43HuN2
 Zu6HagCsjC34/XCw+F7lL+o0Dh9P8KirvevZMqWuw1P3G2TJdkUTHksuwc3svWcNAcEt+4KimRz
 SooUcFcM+oRxn7WZ61wUBVrqKEU9vGhKMCzwDM2n87BIywi9lQYa0WHpRvyL8GgBEj8AplYxvCj
 kWeN4h8J+GmxeRnaIcm0aQh1eq+P5ILV+5Xrui4tdZ+Qm4cFwjp85ilIc8FyhA=
X-JNJ: AAAAAAABPoeYU/QtB8soGZUL9+nNRh+WhDYbRGgyTlMOIiUsBHezo6MO4yVY8+nA2qZiTX
 zE9DIZ0LCIVqxFUP3oaCC1rt4MtRyPwypbGmmtAhYqPnbq6EkDJOd2URKcp08EgR43D5md
 cUPLhSsYUJE13KT4Ydk0F23cMpZRhnDaLfJKfMqR4glXxP57kX+JY8MYgdrAwbxg4Sq5Of
 jlTsj8gsqETkEL6d1LqSXymctR+9wtPCQaD1RIn8Zr2fQq0aiq1sAhe+MMmpelMLHfcMW1
 eAOEanR760PxzRBQIAjZbJkk79tUcnsgdN9q+01Xh2c09sxv2Kwr3OvH0hQnTU+RpbFz6n
 rWw241FeP7TYZ4F22vn9Pd5lkIqqF6BGw8c9RPmkpKVoeVETcYfp2Hkl04SoRDOb14wVYB
 Ve32G7IkrTDN8ChqveXh2Xey6LeMOPUGITNwwjVZNzi4cI2HKrQwwLZ7CL7tTaqEdonbJQ
 EmwfpBMvm0Oo+eCn/zwgIeas0zgJMejJVbtUTrOncYFPLzFlz0RB4Le8txSMDerliSbXUl
 PfY0/zAOcjrqVDVC8PHf1BXPmIt3MqCYT096KyCJabNhYhFfBzDxtgfp7w3MGqMp2PxW5w
 S8Icyx34zeqbgy2JhKVZBKSR2sqYXu6Qy4/SR+4FJAoyGci3Hn10wdmFCjfEBpkVDjVShV
 jgZDgZt+zL6HLLso9QBCSzZTdx9kyW0uNj9q4X32SMA/eLCOLFqkxhp0+XWaF5OY8zFKPh
 9kDcprfqY1SPbcwAFAsYo+6cgGvF1e/l3jeBSbWrQ7baJlhGPq2ryX9TGF1uVQ4+1+h6Ft
 luJwTsr9vQcXfmWfmIbGNkuRzCloRCh7XvwKFNPGYRCNBsAJb6FzF1Scpn2gHD+nbpaVCD
 65Wvhls4GF07nDxzoBbdbI2owdNWcsX2AAIPlscdPB3RXfHPnipXdPS63MBhTNC2rOBt9r
 uO1b5Xql3XXo2zq/6QGM9uztKDNgXInuShudlOvETh4/UEtsYEHHinPMCR/YfQlqMDD17b
 aqEqDU3QCQJNMkm5GySBau9H4h9za7iaB1fEGzBeQ4v/pCRzZJV8x+zYOoxuRhSqSvHN5b
 tmZyngBdGny1A8q2KC52ThtwzSfLMulbDC4UeEDtx+5XhKS+timOWp3QVAPhaSETMsVL3u
 bkxNZtF9HADggUKsvAz2yplCGnqAqNpzfVDRw/OOLlF8M3biUocrmmkwbtAZo5Wx5f4Ens
 D57JduuO9fHzNsizG3OPy+AK6JYHKZYwsq5nljAEk9NN90WntcUwiIZZLRqwBUa/UYAb+i
 P8rLvEA8dTyY+fVGkAzoLyUkycD1F/ZMo2ArKEJUuBthdWCzS25CJud1GaiSoYZqQo+n6M
 e1d+vj3jFtyJn/tTJRk8Wq1hTXR8eJD2Fs4NQVdAab+m6SEru6QXZu3EfDmMrgpY1OdVYR
 64fD+qxFivfi0OVdKsgw0tgvpDAGr2+FFr6OJXJ9z96q73GqGucdguRQLd1/LnLMQHDTVC
 cphODJAmT1BlKBKSWnY=
Received-SPF: pass client-ip=2a01:b747:3003:200::33;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.pv.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 29. Nov 2026, at 18:15, Brian Cain <brian.cain@oss.qualcomm.com> =
wrote:
>=20
> Add the HVX/HLX, HMX and system states to the core file as notes.  HMX =
has
> no architectural registers, but its internal state is useful for =
debugging,
> so it is written for CPUs that have an HMX unit.
>=20
> The global registers and the TLB are the same for every thread.  They =
are
> repeated in each thread's notes so that a thread's notes are
> self-contained.
>=20
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

> ---
> linux-user/hexagon/target_elf.h |   1 +
> target/hexagon/core-dump.h      |  17 ++
> target/hexagon/cpu.h            |   2 +-
> linux-user/hexagon/elfload.c    |  10 +
> target/hexagon/arch_dump.c      |  23 ++-
> target/hexagon/core_notes.c     | 338 ++++++++++++++++++++++++++++++++
> target/hexagon/cpu.c            |   4 +-
> target/hexagon/meson.build      |   1 +
> 8 files changed, 390 insertions(+), 6 deletions(-)
> create mode 100644 target/hexagon/core_notes.c
>=20
> diff --git a/linux-user/hexagon/target_elf.h =
b/linux-user/hexagon/target_elf.h
> index daaec521a76..73d4c1e815f 100644
> --- a/linux-user/hexagon/target_elf.h
> +++ b/linux-user/hexagon/target_elf.h
> @@ -26,6 +26,7 @@
> #include "target/hexagon/core-dump.h"
>=20
> #define HAVE_ELF_CORE_DUMP      1
> +#define HAVE_ELF_CORE_EXTRA_NOTES 1
> #define elf_core_eflags(info)   ((info)->elf_flags)
>=20
> typedef HexagonUserRegs target_elf_gregset_t;
> diff --git a/target/hexagon/core-dump.h b/target/hexagon/core-dump.h
> index a14b495d04d..3b22209bce0 100644
> --- a/target/hexagon/core-dump.h
> +++ b/target/hexagon/core-dump.h
> @@ -34,6 +34,23 @@ typedef struct target_elf_gregset_t {
>=20
> QEMU_BUILD_BUG_ON(sizeof(HexagonUserRegs) !=3D 48 * sizeof(uint32_t));
>=20
> +#define HEXAGON_CORE_NOTE_OWNER "QEMU"
> +#define HEXAGON_CORE_NOTE_VERSION 1
> +
> +enum {
> +    HEXAGON_NT_CTRL =3D 0x100,
> +    HEXAGON_NT_HVX =3D 0x101,
> +    HEXAGON_NT_HLX =3D 0x102,
> +    HEXAGON_NT_SYSREGS =3D 0x103,
> +    HEXAGON_NT_THREAD =3D 0x104,
> +    HEXAGON_NT_TLB =3D 0x105,
> +    HEXAGON_NT_HMX =3D 0x106,
> +};
> +
> +size_t hexagon_core_notes_size(const CPUHexagonState *env);
> +
> +void hexagon_core_fill_notes(void *buf, const CPUHexagonState *env);
> +
> static inline void hexagon_core_copy_regs(HexagonUserRegs *regs,
>                                           const CPUHexagonState *env)
> {
> diff --git a/target/hexagon/cpu.h b/target/hexagon/cpu.h
> index 5739254f1f6..074e46d2a96 100644
> --- a/target/hexagon/cpu.h
> +++ b/target/hexagon/cpu.h
> @@ -283,7 +283,7 @@ G_NORETURN void =
hexagon_raise_exception_err(CPUHexagonState *env,
>  * not stopped.
>  */
> bool hexagon_thread_is_enabled(const CPUHexagonState *thread_env);
> -uint32_t hexagon_greg_read(CPUHexagonState *env, uint32_t reg);
> +uint32_t hexagon_greg_read(const CPUHexagonState *env, uint32_t reg);
> void hexagon_greg_write(CPUHexagonState *env, uint32_t reg, uint32_t =
val);
> void hexagon_cpu_soft_reset(CPUHexagonState *env);
> #endif
> diff --git a/linux-user/hexagon/elfload.c =
b/linux-user/hexagon/elfload.c
> index dac8260b302..46232bae5d7 100644
> --- a/linux-user/hexagon/elfload.c
> +++ b/linux-user/hexagon/elfload.c
> @@ -11,6 +11,16 @@ void elf_core_copy_regs(target_elf_gregset_t *regs, =
const CPUHexagonState *env)
>     hexagon_core_copy_regs(regs, env);
> }
>=20
> +size_t elf_core_extra_notes_size(const CPUHexagonState *env)
> +{
> +    return hexagon_core_notes_size(env);
> +}
> +
> +void elf_core_fill_extra_notes(void *buf, const CPUHexagonState *env)
> +{
> +    hexagon_core_fill_notes(buf, env);
> +}
> +
> abi_ulong get_elf_hwcap(CPUState *cs)
> {
>     HexagonCPUClass *mcc =3D HEXAGON_CPU_GET_CLASS(cs);
> diff --git a/target/hexagon/arch_dump.c b/target/hexagon/arch_dump.c
> index c1b2892e2ad..50911503cd9 100644
> --- a/target/hexagon/arch_dump.c
> +++ b/target/hexagon/arch_dump.c
> @@ -38,18 +38,29 @@ typedef struct HexagonElfNote {
> int hexagon_cpu_write_elf32_note(WriteCoreDumpFunction f, CPUState =
*cs,
>                                  int cpuid, DumpState *s)
> {
> +    CPUHexagonState *env =3D cpu_env(cs);
>     HexagonElfNote note =3D { 0 };
>     HexagonUserRegs regs;
> +    g_autofree void *extra =3D NULL;
> +    size_t extra_size =3D hexagon_core_notes_size(env);
> +    int ret;
>=20
>     note.header.n_namesz =3D cpu_to_dump32(s, sizeof("CORE"));
>     note.header.n_descsz =3D cpu_to_dump32(s, sizeof(note.prstatus));
>     note.header.n_type =3D cpu_to_dump32(s, NT_PRSTATUS);
>     memcpy(note.name, "CORE", sizeof("CORE"));
>     note.prstatus.pr_pid =3D cpu_to_dump32(s, cpuid);
> -    hexagon_core_copy_regs(&regs, cpu_env(cs));
> +    hexagon_core_copy_regs(&regs, env);
>     memcpy(&note.prstatus.pr_reg, &regs, sizeof(regs));
>=20
> -    return f(&note, sizeof(note), s);
> +    ret =3D f(&note, sizeof(note), s);
> +    if (ret < 0) {
> +        return ret;
> +    }
> +
> +    extra =3D g_malloc(extra_size);
> +    hexagon_core_fill_notes(extra, env);
> +    return f(extra, extra_size, s);
> }
>=20
> void hexagon_get_dump_info(const CPUState *cs, ArchDumpInfo *info,
> @@ -67,7 +78,13 @@ void hexagon_get_dump_info(const CPUState *cs, =
ArchDumpInfo *info,
> size_t hexagon_get_note_size(const CPUState *cs, int class, int =
machine,
>                              int nr_cpus)
> {
> -    return sizeof(HexagonElfNote) * nr_cpus;
> +    CPUState *cpu;
> +    size_t size =3D 0;
> +
> +    CPU_FOREACH(cpu) {
> +        size +=3D sizeof(HexagonElfNote) + =
hexagon_core_notes_size(cpu_env(cpu));
> +    }
> +    return size;
> }
>=20
> static bool hexagon_mapping_overlaps(const MemoryMappingList *list,
> diff --git a/target/hexagon/core_notes.c b/target/hexagon/core_notes.c
> new file mode 100644
> index 00000000000..cacae8ab43b
> --- /dev/null
> +++ b/target/hexagon/core_notes.c
> @@ -0,0 +1,338 @@
> +/*
> + * Hexagon ELF core dump notes owned by "QEMU".
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "cpu.h"
> +#include "hw/hexagon/hexagon_hlx.h"
> +#include "mmvec/mmvec_qfloat.h"
> +#ifndef CONFIG_USER_ONLY
> +#include "hw/hexagon/hexagon_globalreg.h"
> +#include "hw/hexagon/hexagon_tlb.h"
> +#include "cpu_helper.h"
> +#endif
> +#include "core-dump.h"
> +
> +typedef struct NoteCursor {
> +    uint8_t *buf;   /* NULL to only measure */
> +    size_t len;
> +} NoteCursor;
> +
> +typedef void (*NoteFill)(NoteCursor *c, const CPUHexagonState *env);
> +
> +static void put_bytes(NoteCursor *c, const void *data, size_t size)
> +{
> +    if (c->buf) {
> +        memcpy(c->buf + c->len, data, size);
> +    }
> +    c->len +=3D size;
> +}
> +
> +static void put_zeros(NoteCursor *c, size_t size)
> +{
> +    if (c->buf) {
> +        memset(c->buf + c->len, 0, size);
> +    }
> +    c->len +=3D size;
> +}
> +
> +static void put_u16(NoteCursor *c, uint16_t val)
> +{
> +    uint16_t le =3D cpu_to_le16(val);
> +
> +    put_bytes(c, &le, sizeof(le));
> +}
> +
> +static void put_u32(NoteCursor *c, uint32_t val)
> +{
> +    uint32_t le =3D cpu_to_le32(val);
> +
> +    put_bytes(c, &le, sizeof(le));
> +}
> +
> +static void put_u64(NoteCursor *c, uint64_t val)
> +{
> +    uint64_t le =3D cpu_to_le64(val);
> +
> +    put_bytes(c, &le, sizeof(le));
> +}
> +
> +static void put_note(NoteCursor *c, uint32_t type, NoteFill fill,
> +                     const CPUHexagonState *env)
> +{
> +    NoteCursor desc =3D { };
> +
> +    fill(&desc, env);
> +
> +    put_u32(c, sizeof(HEXAGON_CORE_NOTE_OWNER));
> +    put_u32(c, desc.len);
> +    put_u32(c, type);
> +    put_bytes(c, HEXAGON_CORE_NOTE_OWNER, =
sizeof(HEXAGON_CORE_NOTE_OWNER));
> +    put_zeros(c, ROUND_UP(sizeof(HEXAGON_CORE_NOTE_OWNER), 4) -
> +                 sizeof(HEXAGON_CORE_NOTE_OWNER));
> +    fill(c, env);
> +    put_zeros(c, ROUND_UP(desc.len, 4) - desc.len);
> +}
> +
> +/*
> + * Layout: version, FRAMELIMIT, FRAMEKEY, VFRAMELIMIT, VSP.
> + */
> +static void fill_ctrl(NoteCursor *c, const CPUHexagonState *env)
> +{
> +    put_u32(c, HEXAGON_CORE_NOTE_VERSION);
> +    put_u32(c, env->gpr[HEX_REG_FRAMELIMIT]);
> +    put_u32(c, env->gpr[HEX_REG_FRAMEKEY]);
> +    put_u32(c, env->gpr[HEX_REG_VFRAMELIMIT]);
> +    put_u32(c, env->gpr[HEX_REG_VSP]);
> +}
> +
> +static const HexagonHVXContext *note_hvx_ctx(const CPUHexagonState =
*env)
> +{
> +#ifdef CONFIG_USER_ONLY
> +    return &env->hvx_ctx;
> +#else
> +    return env->hvx;
> +#endif
> +}
> +
> +/*
> + * Layout: version, vlen (the size of a vector register in bytes), =
nvregs,
> + * nqregs and ext, then the nvregs vector registers, then the nqregs =
predicate
> + * registers of vlen / 8 bytes each.  If ext is 1, which it is where =
qfloat
> + * has extension bits, V79 and later, the vlen / 4 bytes of extension =
bits of
> + * each vector register follow.
> + */
> +static void fill_hvx(NoteCursor *c, const CPUHexagonState *env)
> +{
> +    const HexagonHVXContext *hvx =3D note_hvx_ctx(env);
> +
> +    put_u32(c, HEXAGON_CORE_NOTE_VERSION);
> +    put_u32(c, sizeof_field(MMVector, ub));
> +    put_u32(c, NUM_VREGS);
> +    put_u32(c, NUM_QREGS);
> +    put_u32(c, qfloat_is_extended(env));
> +
> +    for (int i =3D 0; i < NUM_VREGS; i++) {
> +        for (int j =3D 0; j < ARRAY_SIZE(hvx->VRegs[i].ud); j++) {
> +            put_u64(c, hvx->VRegs[i].ud[j]);
> +        }
> +    }
> +    for (int i =3D 0; i < NUM_QREGS; i++) {
> +        for (int j =3D 0; j < ARRAY_SIZE(hvx->QRegs[i].ud); j++) {
> +            put_u64(c, hvx->QRegs[i].ud[j]);
> +        }
> +    }
> +    if (qfloat_is_extended(env)) {
> +        for (int i =3D 0; i < NUM_VREGS; i++) {
> +            put_bytes(c, hvx->VRegs[i].ext, =
sizeof(hvx->VRegs[i].ext));
> +        }
> +    }
> +}
> +
> +/*
> + * Layout: version, vlen (the size of an HLX register in bytes), =
nlregs and
> + * zero, then the nlregs registers.
> + */
> +static void fill_hlx(NoteCursor *c, const CPUHexagonState *env)
> +{
> +    const HexagonHLXContext *hlx =3D env->hlx_ctx;
> +
> +    put_u32(c, HEXAGON_CORE_NOTE_VERSION);
> +    put_u32(c, HLX_VEC_SIZE_BYTES);
> +    put_u32(c, NUM_LREGS);
> +    put_u32(c, 0);
> +
> +    for (int i =3D 0; i < NUM_LREGS; i++) {
> +        for (int j =3D 0; j < ARRAY_SIZE(hlx->LRegs[i].ud); j++) {
> +            put_u64(c, hlx->LRegs[i].ud[j]);
> +        }
> +    }
> +}
> +
> +/*
> + * HMX has no architectural registers, so this is its internal =
HmxState.
> + * Layout: version and the HMX_* dimensions, then the HmxState fields =
in the
> + * order below.  Array elements keep their HmxState widths, scalars =
are 32 bits.
> + */
> +static void fill_hmx(NoteCursor *c, const CPUHexagonState *env)
> +{
> +    const HmxState *hmx =3D env->hmx_state;
> +
> +    put_u32(c, HEXAGON_CORE_NOTE_VERSION);
> +    put_u32(c, HMX_NUM_ACC_SETS);
> +    put_u32(c, HMX_NUM_CVT_AGES);
> +    put_u32(c, HMX_NUM_BIAS_SETS);
> +    put_u32(c, HMX_SPATIAL_DIM_FXP);
> +    put_u32(c, HMX_SPATIAL_DIM_FP);
> +    put_u32(c, HMX_OUTPUT_CHANNELS);
> +    put_u32(c, HMX_ACT_CACHE_SIZE);
> +
> +    for (int i =3D 0; i < HMX_NUM_ACC_SETS; i++) {
> +        for (int y =3D 0; y < HMX_SPATIAL_DIM_FXP; y++) {
> +            for (int x =3D 0; x < HMX_OUTPUT_CHANNELS; x++) {
> +                put_u32(c, hmx->acc[i].fxp_primary.data[y][x]);
> +            }
> +        }
> +        for (int y =3D 0; y < HMX_SPATIAL_DIM_FP; y++) {
> +            for (int x =3D 0; x < HMX_OUTPUT_CHANNELS; x++) {
> +                put_u64(c, hmx->acc[i].fp_primary.data[y][x]);
> +            }
> +        }
> +    }
> +    for (int i =3D 0; i < HMX_NUM_CVT_AGES; i++) {
> +        for (int y =3D 0; y < HMX_SPATIAL_DIM_FXP; y++) {
> +            for (int x =3D 0; x < HMX_OUTPUT_CHANNELS; x++) {
> +                put_u16(c, hmx->cvt_fxp[i].data[y][x]);
> +            }
> +        }
> +    }
> +    for (int i =3D 0; i < HMX_NUM_CVT_AGES; i++) {
> +        for (int y =3D 0; y < HMX_SPATIAL_DIM_FP; y++) {
> +            for (int x =3D 0; x < HMX_OUTPUT_CHANNELS; x++) {
> +                put_u16(c, hmx->cvt_fp[i].data[y][x]);
> +            }
> +        }
> +    }
> +    for (int y =3D 0; y < HMX_SPATIAL_DIM_FXP; y++) {
> +        for (int x =3D 0; x < HMX_OUTPUT_CHANNELS; x++) {
> +            put_u16(c, hmx->cvt_future_fxp.data[y][x]);
> +        }
> +    }
> +    for (int i =3D 0; i < HMX_NUM_BIAS_SETS; i++) {
> +        for (int x =3D 0; x < HMX_OUTPUT_CHANNELS; x++) {
> +            put_u64(c, hmx->bias_raw[i][x]);
> +        }
> +    }
> +    put_u32(c, hmx->current_acc_set);
> +    put_bytes(c, hmx->act_buffer, sizeof(hmx->act_buffer));
> +
> +    put_u32(c, hmx->act_rs);
> +    put_u32(c, hmx->act_type);
> +    put_u32(c, hmx->is_f8_odd);
> +    put_u32(c, hmx->fp8_odd_sel);
> +    put_u32(c, hmx->format_offset);
> +    put_u32(c, hmx->tile_x_mask);
> +    put_u32(c, hmx->tile_y_mask);
> +    put_u32(c, hmx->tile_x_inc);
> +    put_u32(c, hmx->tile_y_inc);
> +    put_u32(c, hmx->fx);
> +    put_u32(c, hmx->fy);
> +    put_u32(c, hmx->ch_start);
> +    put_u32(c, hmx->ch_stop);
> +    put_u32(c, hmx->y_start);
> +    put_u32(c, hmx->y_stop);
> +    put_u32(c, hmx->y_dilate);
> +    put_u32(c, hmx->blocks);
> +    put_u32(c, hmx->dY);
> +    put_u32(c, hmx->group_conv);
> +    put_u32(c, hmx->group_size);
> +    put_u32(c, hmx->group_count);
> +    put_u32(c, hmx->mac_cycle_limit);
> +    put_u32(c, hmx->cvt_fxp_pending);
> +    put_u32(c, hmx->cvt_fxp_pending_age);
> +    put_u32(c, hmx->cvt_acc_clear_pending);
> +    put_u32(c, hmx->cvt_acc_clear_set);
> +}
> +
> +#ifndef CONFIG_USER_ONLY
> +/*
> + * Layout: version, nsregs, ngregs and zero, then the nsregs system =
registers
> + * by register number, with the thread's own ones below =
HEX_SREG_GLB_START
> + * and the global ones from there on, then the ngregs guest =
registers.
> + */
> +static void fill_sysregs(NoteCursor *c, const CPUHexagonState *env)
> +{
> +    const HexagonCPU *cpu =3D env_archcpu(env);
> +
> +    put_u32(c, HEXAGON_CORE_NOTE_VERSION);
> +    put_u32(c, NUM_SREGS);
> +    put_u32(c, NUM_GREGS);
> +    put_u32(c, 0);
> +
> +    for (int i =3D 0; i < NUM_SREGS; i++) {
> +        if (i < HEX_SREG_GLB_START) {
> +            put_u32(c, env->t_sreg[i]);
> +        } else {
> +            put_u32(c, cpu->globalregs ?
> +                    hexagon_globalreg_read(cpu->globalregs, i,
> +                                           env->threadId) : 0);
> +        }
> +    }
> +    for (int i =3D 0; i < NUM_GREGS; i++) {
> +        put_u32(c, hexagon_greg_read(env, i));
> +    }
> +}
> +
> +/*
> + * Layout: version, the thread number, the CPU mode (HEX_CPU_MODE_*), =
the TLB
> + * lock state and count, and the K0 lock state and count.
> + */
> +static void fill_thread(NoteCursor *c, const CPUHexagonState *env)
> +{
> +    put_u32(c, HEXAGON_CORE_NOTE_VERSION);
> +    put_u32(c, env->threadId);
> +    put_u32(c, get_cpu_mode(env));
> +    put_u32(c, env->tlb_lock_state);
> +    put_u32(c, env->tlb_lock_count);
> +    put_u32(c, env->k0_lock_state);
> +    put_u32(c, env->k0_lock_count);
> +}
> +
> +/*
> + * Layout: version, the number of entries and two zeroes, then the =
entries as
> + * the 64-bit values that tlbw takes.
> + */
> +static void fill_tlb(NoteCursor *c, const CPUHexagonState *env)
> +{
> +    HexagonTLBState *tlb =3D env_archcpu(env)->tlb;
> +    uint32_t num_entries =3D hexagon_tlb_get_num_entries(tlb);
> +
> +    put_u32(c, HEXAGON_CORE_NOTE_VERSION);
> +    put_u32(c, num_entries);
> +    put_u32(c, 0);
> +    put_u32(c, 0);
> +
> +    for (uint32_t i =3D 0; i < num_entries; i++) {
> +        put_u64(c, hexagon_tlb_read(tlb, i));
> +    }
> +}
> +#endif
> +
> +static void put_all_notes(NoteCursor *c, const CPUHexagonState *env)
> +{
> +    const HexagonCPU *cpu =3D env_archcpu(env);
> +
> +    put_note(c, HEXAGON_NT_CTRL, fill_ctrl, env);
> +    if (note_hvx_ctx(env) && cpu->cfg.hex_def->hex_version >=3D =
HEX_VER_V60) {
> +        put_note(c, HEXAGON_NT_HVX, fill_hvx, env);
> +    }
> +    if (env->hlx_ctx && cpu->cfg.hex_def->hex_version >=3D =
HEX_VER_V85) {
> +        put_note(c, HEXAGON_NT_HLX, fill_hlx, env);
> +    }
> +    if (env->hmx_state) {
> +        put_note(c, HEXAGON_NT_HMX, fill_hmx, env);
> +    }
> +#ifndef CONFIG_USER_ONLY
> +    put_note(c, HEXAGON_NT_SYSREGS, fill_sysregs, env);
> +    put_note(c, HEXAGON_NT_THREAD, fill_thread, env);
> +    put_note(c, HEXAGON_NT_TLB, fill_tlb, env);
> +#endif
> +}
> +
> +size_t hexagon_core_notes_size(const CPUHexagonState *env)
> +{
> +    NoteCursor c =3D { };
> +
> +    put_all_notes(&c, env);
> +    return c.len;
> +}
> +
> +void hexagon_core_fill_notes(void *buf, const CPUHexagonState *env)
> +{
> +    NoteCursor c =3D { .buf =3D buf };
> +
> +    put_all_notes(&c, env);
> +}
> diff --git a/target/hexagon/cpu.c b/target/hexagon/cpu.c
> index 5f7f22fa2ea..a9e3f93c3c9 100644
> --- a/target/hexagon/cpu.c
> +++ b/target/hexagon/cpu.c
> @@ -990,11 +990,11 @@ static void hexagon_cpu_class_init(ObjectClass =
*c, const void *data)
> }
>=20
> #ifndef CONFIG_USER_ONLY
> -uint32_t hexagon_greg_read(CPUHexagonState *env, uint32_t reg)
> +uint32_t hexagon_greg_read(const CPUHexagonState *env, uint32_t reg)
> {
>     uint32_t ssr =3D env->t_sreg[HEX_SREG_SSR];
>     int ssr_ce =3D GET_SSR_FIELD(SSR_CE, ssr);
> -    HexagonCPU *cpu =3D env_archcpu(env);
> +    const HexagonCPU *cpu =3D env_archcpu(env);
>=20
>     if (reg <=3D HEX_GREG_G3) {
>         return env->greg[reg];
> diff --git a/target/hexagon/meson.build b/target/hexagon/meson.build
> index b9b2a2d9740..23fa3f65fdb 100644
> --- a/target/hexagon/meson.build
> +++ b/target/hexagon/meson.build
> @@ -292,6 +292,7 @@ hexagon_softmmu_ss =3D ss.source_set()
>=20
> hexagon_ss.add(files(
>     'cpu.c',
> +    'core_notes.c',
>     'translate.c',
>     'op_helper.c',
>     'gdbstub.c',
> --=20
> 2.34.1
>=20


