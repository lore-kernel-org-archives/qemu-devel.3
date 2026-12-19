Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2ED9606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 04:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z57VAGGG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeleN-000849-Hm; Fri, 18 Dec 2026 23:02:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mdspan.github@gmail.com>)
 id 1xeleM-00083b-40
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 23:02:26 -0500
Received: from mail-qv2-x05.google.com ([2607:f8b0:4864:33::5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mdspan.github@gmail.com>)
 id 1xeleK-0002HF-6R
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 23:02:25 -0500
Received: by mail-qv2-x05.google.com with SMTP id
 6a1803df08f44-921e3f3a1c9so17319506d6.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 20:02:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797652942; cv=none;
 d=google.com; s=arc-20260327;
 b=UQXqMeQc/fzeSU1hDRLavkftiJM/ggsWke/4qT11MayDxK/ubhGgh4Fba0Xgsmv7dc
 2f/wferpXfzhyV4f+fiqJ73wy+zaCEbRInWIrQi/GDpRDUyIDOOuRqxCmu45VujLg1pN
 JHDxaNM1/sDjJhF08pC8E6XUgFlxBTsD/ufll1MYBBDi9Ty1wn5oO7dFeom/AOgb47Pm
 BsBH1DRhLeby/k6KQCBeap3O4hAJpK0LDSq+ulnqfOftNn6aNFsy4rTYUqsiedl8RO3c
 //d0WERwOq0bV4nyMg1JjSwoiDy5421euagOuwjyraXwtOm5a4EszGs+HjuiBgNJF1g+
 tCZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=w0tI7EzZVMbNChPoioOCofQvpxjUQEdTRXQsDr/+1dI=;
 fh=TFwZ/DSlXzZwsHl64+f9ndbZTRy1SI8BMmH3fIO4seM=;
 b=M2F04od4OfksWF9fSboxWuvavo+ZiZdMLP5eHhl7O7RltMY7cWvTIB35p+7vVd/KHZ
 wivpB+lp5SUale4Jo3NTlPkcN4h7fw6e5ulB+yTyOH0NRW8sdq22PEA0zCd0uZEyQefP
 u0IMmZKzbRiREFXwEWbcO/g8KDXP1b9UZrFIpuTZdk4a5gINfW99Cy4ToHjRHHrZgPEO
 As4IDyvU9eKmOqBiBAKPpVNymkASiAcJ61xecLe2p1z1RIIP1QmzIA+ClEAg5DkvHnEZ
 yrsF8ChiHgSY2pw3M1SpZMl6XWGo2l9RLyVKuVbvZMOhAIc/9/eZxGfXWVlXhtz9pyDW
 8L/w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797652942; x=1798257742; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=w0tI7EzZVMbNChPoioOCofQvpxjUQEdTRXQsDr/+1dI=;
 b=Z57VAGGGgmQxeLT13NC2y3i9PS4xjkRI6/nwb1dK8mFE1+pPEZpkh3e5Wl/e8iOrfZ
 KvbQI4hjmglhR8CP/x3uaEQEmXJqCHVyay7fjQBTOhJ9S+zVbWbDYiJCak5Bw8xpVwkl
 gX3y3cOwzmwlhC3hluAjlg+rAd2OthMnvr9Dw4TOO5FI/ucH+W0qRKmEAOm6Hlzc/KIp
 IxOoKwVH1Q+sK8fJ3kKEtuN5+Rhf3OxRT1BdOg6jzplyRCFFYelBybFn+PexqsHeaJxd
 r+9/aJkTdWbi5dqE1WW9bIknqYNIkOPxBtQsjGIVMehR2ovdLbXV9D3sQofDjI5jWXMN
 10Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797652942; x=1798257742;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w0tI7EzZVMbNChPoioOCofQvpxjUQEdTRXQsDr/+1dI=;
 b=thBaQmre+bSiIGQ1ZeQzg7VKLl818zMuiweZhIrL7hzR+TtQQTfX7RzTD6+3iPEBrs
 scr3aSO12Mfs4JQS6NP5gsFi4vmJoGLt7PfeqFc4X9GuyvsDweIVD5/PZsOKo1pWUV+J
 8WFJ69T6y7vT/jvFBRYADHyh0wEa+Wjo5SpriVAgSMpbuPDLKgPoc8bdi92yMKoUNHsd
 b266h9KCJuQ8lUbAV35tXfGWXtFyOd82QrJf6225tEnIeMqzgc3BxP+m6wAdtSPnQtxB
 WOMfouyiUZvneR+AlbmEPa5A7vLeiZ1plK+Tenw9+YDmmBP8G22kPrBqcPr/ZwTcA/+v
 rhQQ==
X-Gm-Message-State: AB4q+uFTkJk42QMDOTvf+Bmzdl+flZ0RUHiM57S7Rrqn4u3Lq5jLDKLT
 PuOhIfcQyezu3+cCJati611rbY3edT9HsIzxuq4cCqoPPuTQDca3tGtQr6w4c9OV/8xJ02DgkZp
 3/hSvpxVrbcoUyMyn3ORSExKaqio8UGM2XslL8Pg=
X-Gm-Gg: AZFdTZeyE4v2TwnXD3xEfPVLl7pujGIWx1XS/q5mtgk+wCe9+Z+CF/iADF6NtDQgEzC
 HhT3t8K68isrSTXjxyuuV1M1Fu/PgOEryJXbyw3X1qMpc58/NzZhPq6cPbHEgstLF52SUSOCmR0
 ksTgen82i4im2lvmdFPskSr2n2gmfO8rCyX9Qms+SFlRqqIO+0m9R1O+HB4qcPaLB++PyT6h6f2
 wS6pbQYqFwecBbmiagCU0o9o3s/6ZmG/x40LkbZZqNkdnWWGP9xHMIOMc4O2NqDM6QgkO8rYCgl
 n0OIWDYpwrI856Ba61R7bF1m7LnfzoRCpbAtv0PFN2GX8RauSiFF+sdiHnV+fpHOepOrBUs0g0K
 tJOtoKvyuAhy1Fqy5W/nXYaFsBe5rmeNg0Vi/0Va9W+UGReqS6MhhCaERlZlmjGDXWiQC9ksuUh
 OCVdu8TMETT4mG4w==
X-Received: by 2002:a05:6214:e85:b0:91e:8160:55b3 with SMTP id
 6a1803df08f44-9246edb54fdmr12576066d6.53.1797652942217; Fri, 18 Dec 2026
 20:02:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124101655.2269531-1-mdspan.github@gmail.com>
In-Reply-To: <20261124101655.2269531-1-mdspan.github@gmail.com>
From: Tim <mdspan.github@gmail.com>
Date: Fri, 18 Dec 2026 22:02:11 -0600
X-Gm-Features: Aa3M54o3-SbZ9MY3uqZUJZjl2z3inweZmT_iHptglL18pYWvZC5vHIvF016TVUk
Message-ID: <CALU8FV9B113VK+fTSOVt31oF6x4JSzZCmGaTsn4G+vq9nj9HbA@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] target/i386: emulate LAM in TCG
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com, richard.henderson@linaro.org, zhao1.liu@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:33::5;
 envelope-from=mdspan.github@gmail.com; helo=mail-qv2-x05.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping.

https://lore.kernel.org/qemu-devel/20261124101655.2269531-1-mdspan.github@g=
mail.com/

Now that 11.2 is out, could someone take a look?

Thanks,
Tim

On Tue, Nov 24, 2026 at 4:17=E2=80=AFAM Tim <mdspan.github@gmail.com> wrote=
:
>
> This series emulates LAM in TCG for x86_64 system mode and reports it
> in "-cpu max". linux-user support will follow in a separate series.
>
> Patch 1 keeps the CR3 LAM bits out of the PML5 table address. Patch 2
> makes the large-page check in tlb_flush_range_locked() compare under
> the flush mask, as agreed in [2]. Patch 3 adds MMU indexes for
> LAM-masked data accesses. Patch 4 is the LAM emulation, and patch 5
> adds a system-mode test.
>
> The design follows the RFC thread [1]:
>
> - On a TLB miss, get_physical_address() masks the address and runs
>   the canonical check and the page walk on the result. The entry is
>   installed under the tagged address, so each tag of a page has its
>   own entry. INVLPG and INVLPGA flush every tagged alias with
>   tlb_flush_page_bits_by_mmuidx(), and a change of CR4.LAM_SUP
>   flushes the TLB.
>
> - Patch 3 adds LAM forms of the three 64-bit data MMU indexes and an
>   hflags bit, HF_LAM, that is set while LAM is enabled. With HF_LAM
>   set, data accesses use the LAM indexes, and only those are masked.
>   Instruction fetches always use the normal indexes, so fetch and
>   data entries for a tagged address are in separate TLBs. Without
>   LAM, only the normal indexes are used.
>
> - Exceptions do not report the tagged address, which answers
>   Richard's question [3]. On #PF, CR2 receives the masked address
>   (SDM Vol. 3A, section 4.4.3), and #GP reports no address.
>
> - gdbstub, monitor, and qemu_plugin_translate_vaddr() translate a
>   tagged address as a data access does.
>
> Known gaps:
>
> - Data breakpoints on an untagged address do not fire for accesses
>   through a tagged alias.
>
> - With LAM_U48 and 5-level paging, gdbstub, monitor, and
>   qemu_plugin_translate_vaddr() translate an instruction address at
>   or above 2^47 as a data address, not as a fetch does.
>
> v3:
> - Patch 3: LAM forms of the 64-bit data MMU indexes, selected by the
>   new HF_LAM bit, in place of the fetch MMU indexes, as Richard
>   suggested [5] and agreed [6].
> - Patch 4: mask only for the LAM MMU indexes.
> - Patch 5: test exception delivery with a tagged IDTR base, which
>   covers the LAM indexes from x86_mmu_index_kernel_pl().
>
> v2:
> - New patch 3: separate MMU indexes for instruction fetch, as
>   Richard suggested [4].
> - Patch 4: mask only for non-fetch MMU indexes.
> - Patch 5: set exe_name only where it differs from the default, for
>   the check added in commit 1138de1d.
>
> v2: https://lore.kernel.org/qemu-devel/20261120104431.733136-1-mdspan.git=
hub@gmail.com/
> v1: https://lore.kernel.org/qemu-devel/20261110130108.706228-1-mdspan.git=
hub@gmail.com/
>
> [1] https://lists.nongnu.org/archive/html/qemu-devel/2026-10/msg01840.htm=
l
> [2] https://lists.nongnu.org/archive/html/qemu-devel/2026-11/msg01599.htm=
l
> [3] https://lists.nongnu.org/archive/html/qemu-devel/2026-10/msg05620.htm=
l
> [4] https://lore.kernel.org/qemu-devel/4a2dd42c-fe8e-46ad-a74c-bae94d088b=
e8@linaro.org/
> [5] https://lists.nongnu.org/archive/html/qemu-devel/2026-11/msg04655.htm=
l
> [6] https://lists.nongnu.org/archive/html/qemu-devel/2026-11/msg04942.htm=
l
>
> Tim (5):
>   target/i386: mask the PML5 table address taken from CR3
>   accel/tcg: compare large pages under the flush mask
>   target/i386: add MMU indexes for LAM-masked data accesses
>   target/i386: emulate LAM in TCG
>   tests/tcg/x86_64: add a LAM system test
>
>  accel/tcg/cputlb.c                   |   4 +-
>  target/i386/cpu.c                    |   2 +-
>  target/i386/cpu.h                    |  89 ++-
>  target/i386/helper.c                 |  21 +-
>  target/i386/tcg/seg_helper.c         |   2 +-
>  target/i386/tcg/system/excp_helper.c |  15 +-
>  target/i386/tcg/system/misc_helper.c |  24 +-
>  target/i386/tcg/system/svm_helper.c  |   3 +-
>  target/i386/tcg/tcg-cpu.c            |  12 +-
>  tests/tcg/x86_64/system/boot.S       |  14 +
>  tests/tcg/x86_64/system/lam.c        | 835 +++++++++++++++++++++++++++
>  tests/tcg/x86_64/system/meson.build  |  16 +
>  12 files changed, 1018 insertions(+), 19 deletions(-)
>  create mode 100644 tests/tcg/x86_64/system/lam.c
>
> base-commit: 45b7c3e45e2b778e560a0734daa6aa0059bc0edc
> --
> 2.47.3
>

