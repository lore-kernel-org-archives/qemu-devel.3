Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E349606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yX0esbSf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4ut-00051f-Pv; Fri, 11 Dec 2026 13:00:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xc4uq-00051J-9Z
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:00:21 -0500
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xc4un-0006cP-E5
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:00:20 -0500
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-6c2a323e1cbso658372a12.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 10:00:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797012015; cv=none;
 d=google.com; s=arc-20260327;
 b=RR7VPEy/EnEObk3xsh/qvT6fJIv9ECYTsR0l1AJwWavOb34/LBD7tf2mZeXKbuVvbH
 Lvkt95VWiecNdUN3deHDRmHuA1mQmTJOPP9N9bBFO0l0X+GfP+v2ErVwEBdlLU++7LB8
 hNsICveQf/1uQpMpwQBUA/ZmvC4SMupeR+CA6rP77855JKs1wbcx9CSrVT0Jo56t35Ye
 C8CytT7CXc0klMC6MqH9y9gEl96N1DukMGsfR7k4VixB+at6gBrezBRrFBGV+RwPZtNZ
 DROPTBcLKVHMd9wo1swmnc3cWpX9nOLRUIPnkaQx4CpJlX4NeZ8QgG9d6N8guS6E+LJx
 eVoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Ojb89B/+80SvUtsMjfsHL1kWPLCK0JQPz7hY7bYebJI=;
 fh=y93JZc9BDAfsc+rtvFQiFB3mhxK9KEmiKCobMpQIn2E=;
 b=PqZtNIGUb4RB8Goy+nlaP+6XLSbTduIMlh9bbXzsfS+KBxXUa2KmpWRI9N0hUwK7iV
 K+1tB1qzuBCoLv4XRE1RCV9la9tykqukIa9CnnKQsVmBLwl95KoKoXg7d/GPADdH0dQc
 ituqekxZZaXWvOhSlSXwIqn0/oIr3u6+Tgx83oglnwSFEd4bJVmxeRb8H/6EgkOl2MRg
 JQQlav/4QUS+0l716sh4PEbNt1aMxzG2WoSlLTesU9gjRbvzQxzHbVBsdiBVyMv96IKE
 nblCu4QzTZZCUwwNDlankY9twe9XT2wVOOpu5lEFaBb2zT1lHd/8tecDSs6nQG8bcesb
 R/5g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797012015; x=1797616815; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ojb89B/+80SvUtsMjfsHL1kWPLCK0JQPz7hY7bYebJI=;
 b=yX0esbSfEPpR0UW//0LsEgvEFCTCz8iG0E4l32MN8zluC0YrhXAbFmuRHGsOQ3oCqU
 sr9qUQ2y59eMwtQ9ulIVsr0qmuAEMNIGqsv1VE7QtxhFZ0ty/n13CiX56heMmN7RvL8/
 6XQCZpmJvbnDT/GKx5MeCEkFW05z+Vbly25/t4rErsmk8F/cSJJ6+LTp8XJfh3xga0V7
 h8UDJkoJJIFf1mKU0Rswy8xlkYjsuZdDx2gIhIUIFffr7W+fEH3iKBEHYZ7YvNA/2hKo
 PInTRsy6bqLU7E1JCXnwiBQaUmEhDR90pHgl2BzSZxsShSYZ43GFXcdxbIS4eCdZzPg1
 r/lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797012015; x=1797616815;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ojb89B/+80SvUtsMjfsHL1kWPLCK0JQPz7hY7bYebJI=;
 b=ujQlhPmwLvXu4hHNy8fW3Sa/fzLC8K4UgaPx1nDOHNfw/aj6bzVXGoeeuYC+V7knsf
 t8A/DtHtMaJxmJY0APIbnQh2b+iMkz9rXUSYm9oP+B2rz3/sFX4+AR6EahBRXONvoW/1
 JNk3TymGIqz835wtIP3iSTahDO+jk/fEP7DyIu2GQ1LQLrPbvtO/MbvSxHIFT1BX3I7x
 VuGKfGyMsW6b1zaF7NX5cmOdgMDeIEGyRuinBzHGF6TzL5RxDJnRm1lhKEVj56kAMT8K
 RJ+fVvoYjmzQH8ubNInH2ooWq+WiTFd3R76gsvgCVrSf/zLcmp/pTmQuisKhToeCyOYr
 i/jA==
X-Gm-Message-State: AB4q+uG30tPebTMkXmxT3G3JHuwgAoFa6Mr4aUqpHzC1NrtCG9UTs+Hl
 E3R5LTcbcaPSPKCDiHfaEMdZRMkpzU77CNgrRZoEQpRo4daR8UVOTgC5BAW7XIH3FR6yin8ZDvE
 6DBxEmRjiO0eZnK0YHq0SvYFCFvjdr0s=
X-Gm-Gg: AZFdTZd+DpMfKhx8vQnfcBk04d6iOVSRAdspgTE11fdKH+yIvOuPwIudRWpZqqCcIBA
 cYwsTiFJwclcp6/p7rR0v9p1aJ7efmKue6tMb8vSlWHKC4zNN0v/+/gXU0gpsAgf6a0BwgqJggK
 2wQo5wR4pBS9spXLzWquNUKQwO6lzU6evu0awdW/entYZF8aU4mdFwyuxi3EWhkbqL1HstOyNdg
 bqNHjZdQv9FL6ODwTrHanMvaeyDiP4KG3MDFvmYZmkoVqN2bjG8O0x/+NS/tOg4I+6Vjbj//hug
 1zZitO2C06mIf+3oAC575FjH9Ktcmwh4PL07ZWT2n0d3155YZCNyXzGsKwQlNhR+A+fsSaDYTia
 6+tQQ+8+rn49PGLqySgrbpCk/ayoT/hjo0OoXqOi2UT9bogjKvAowI0hl6PIWfLh4VGH/d5ZBFM
 lx/NazeA9M+PrrtnsxruLJ1GOUIvd7vpn4M7301hH6CuNEYUr9e5VK
X-Received: by 2002:a17:906:9fcc:b0:c52:75aa:9bc0 with SMTP id
 a640c23a62f3a-c55e9dbc69dmr4011666b.11.1797012015120; Fri, 11 Dec 2026
 10:00:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-ufs_fixes-v2-0-ca94b09a3f76@oss.tenstorrent.com>
 <20261211-ufs_fixes-v2-1-ca94b09a3f76@oss.tenstorrent.com>
In-Reply-To: <20261211-ufs_fixes-v2-1-ca94b09a3f76@oss.tenstorrent.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 12:00:01 -0600
X-Gm-Features: Aa3M54pJpBSDk40BFZULpMhBfsBQAuiVA7hAsjdeDk2af83x3cssJcoUYtyNfcQ
Message-ID: <CAHDi9tqiFK+bck6NfWpd9B6JjnGBe9H2_f1vjERJ2iodt_TfkA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] hw/ufs: Make num rx/tx lanes reported to the guest
 configurable
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Jeuk Kim <jeuk20.kim@samsung.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, mps@arvanta.net, 
 tgamblin@baylibre.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=aleszlucero@gmail.com; helo=mail-ed1-x531.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Compile, tested and ran existing ufs qtests (qos-test) on riscv64 with no
regressions.

Reviewed-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

(An optional follow-up, adding a qtest case in tests/qtest/ufs-test.c to
exercise the num-lanes property and its boundary check would be nice.)

El vie, 11 dic 2026 a la(s) 11:10=E2=80=AFa.m., Anirudh Srinivasan
(asrinivasan@oss.tenstorrent.com) escribi=C3=B3:
>
> Some SoCs have UFS controllers that support more than 1 Tx/Rx
> lane. A property in the DT node for the UFS controller
> "lanes-per-direction" specifies the value, and Linux checks value
> against what the controller returns. This check errors out in QEMU
> because the UFS implementation always returns 1.
>
> [    1.644609] scsi host0: ufshcd
> [    1.656590] ufshcd-spacemit c0e00000.ufshc: Tx lane mismatch [config,r=
eported] [2,1]
> [    1.657073] ufshcd-spacemit c0e00000.ufshc: link startup failed -67
> [    1.660505] ufshcd-spacemit c0e00000.ufshc: error -ENOLINK: Initializa=
tion failed with error -67
> [    1.661176] ufshcd-spacemit c0e00000.ufshc: probe with driver ufshcd-s=
pacemit failed with error -67
>
> Add a "num-lanes" qdev property to the ufs controller to make this value
> configurable.
>
> Suggested-by: Trevor Gamblin <tgamblin@baylibre.com>
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>  docs/system/devices/ufs.rst |  3 +++
>  hw/ufs/ufs-pci.c            |  1 +
>  hw/ufs/ufs-sysbus.c         |  1 +
>  hw/ufs/ufs.c                | 18 +++++++++++++-----
>  hw/ufs/ufs.h                |  1 +
>  5 files changed, 19 insertions(+), 5 deletions(-)
>
> diff --git a/docs/system/devices/ufs.rst b/docs/system/devices/ufs.rst
> index 7e1fa671ab..c493806d53 100644
> --- a/docs/system/devices/ufs.rst
> +++ b/docs/system/devices/ufs.rst
> @@ -63,6 +63,9 @@ Host Controller Properties
>    Maximum and minimum WriteBooster buffer size, in allocation units.
>    ``wb-min-size`` must not exceed ``wb-max-size``.
>
> +``num-lanes`` (default 1, maximum 2)
> +  Number of Rx/Tx lanes supported by the controller advertised to the gu=
est.
> +
>  Logical Unit Properties
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> diff --git a/hw/ufs/ufs-pci.c b/hw/ufs/ufs-pci.c
> index 8a2268f11f..f582b9baf4 100644
> --- a/hw/ufs/ufs-pci.c
> +++ b/hw/ufs/ufs-pci.c
> @@ -79,6 +79,7 @@ static const Property ufs_pci_props[] =3D {
>                         ufs.params.fault_inject_mode,
>                         UFS_FAULT_INJECT_ABORT_SUCCESS,
>                         ufs_prop_fault_inject_mode, UfsFaultInjectMode),
> +    DEFINE_PROP_UINT8("num-lanes", UfsPciState, ufs.params.num_lanes, 1)=
,
>  };
>
>  static const VMStateDescription ufs_pci_vmstate =3D {
> diff --git a/hw/ufs/ufs-sysbus.c b/hw/ufs/ufs-sysbus.c
> index 7e85d8fc4c..1554cf1cc6 100644
> --- a/hw/ufs/ufs-sysbus.c
> +++ b/hw/ufs/ufs-sysbus.c
> @@ -52,6 +52,7 @@ static const Property ufs_sysbus_props[] =3D {
>                         ufs.params.fault_inject_mode,
>                         UFS_FAULT_INJECT_ABORT_SUCCESS,
>                         ufs_prop_fault_inject_mode, UfsFaultInjectMode),
> +    DEFINE_PROP_UINT8("num-lanes", SysbusUfsState, ufs.params.num_lanes,=
 1),
>  };
>
>  static const VMStateDescription ufs_sysbus_vmstate =3D {
> diff --git a/hw/ufs/ufs.c b/hw/ufs/ufs.c
> index 3de67831ea..357f0d14df 100644
> --- a/hw/ufs/ufs.c
> +++ b/hw/ufs/ufs.c
> @@ -28,6 +28,7 @@
>  #define UFS_MAX_NUTRS 32
>  #define UFS_MAX_NUTMRS 8
>  #define UFS_MCQ_QCFGPTR 2
> +#define UFS_MAX_NUM_LANES 2
>
>  /* Each value represents the temperature in celsius as (value - 80) */
>  #define UFS_TEMPERATURE 120
> @@ -393,17 +394,17 @@ static void ufs_process_db(UfsHc *u, uint32_t val)
>  }
>
>  /*
> - * Return canned PA layer attribute values. The emulated link has no PHY=
,
> - * so these are purely declarative: a single lane in HS-Gear 4, FAST_MOD=
E.
> + * Return canned PA layer attribute values. The emulated link has no PHY=
, so
> + * these are purely declarative: u->params.num_lanes in HS-Gear 4, FAST_=
MODE.
>   */
> -static uint32_t ufs_uic_dme_get_value(uint16_t attr_id)
> +static uint32_t ufs_uic_dme_get_value(UfsHc *u, uint16_t attr_id)
>  {
>      switch (attr_id) {
>      case UFS_ATTR_PA_AVAILTXDATALANES:
>      case UFS_ATTR_PA_AVAILRXDATALANES:
>      case UFS_ATTR_PA_CONNECTEDTXDATALANES:
>      case UFS_ATTR_PA_CONNECTEDRXDATALANES:
> -        return 1;
> +        return u->params.num_lanes;
>      case UFS_ATTR_PA_MAXRXHSGEAR:
>      case UFS_ATTR_PA_MAXRXPWMGEAR:
>          return 4;
> @@ -434,7 +435,7 @@ static void ufs_process_uiccmd(UfsHc *u, uint32_t val=
)
>      case UFS_UIC_CMD_DME_GET:
>      case UFS_UIC_CMD_DME_PEER_GET:
>          attr_id =3D (u->reg.ucmdarg1 >> 16) & 0xFFFF;
> -        u->reg.ucmdarg3 =3D ufs_uic_dme_get_value(attr_id);
> +        u->reg.ucmdarg3 =3D ufs_uic_dme_get_value(u, attr_id);
>          u->reg.ucmdarg2 =3D UFS_UIC_CMD_RESULT_SUCCESS;
>          break;
>      case UFS_UIC_CMD_DME_SET:
> @@ -3042,6 +3043,13 @@ static bool ufs_check_constraints(UfsHc *u, Error =
**errp)
>          return false;
>      }
>
> +    if (u->params.num_lanes > UFS_MAX_NUM_LANES || u->params.num_lanes =
=3D=3D 0) {
> +        error_setg(
> +          errp, "num-lanes must be less than or equal to %d and not equa=
l to 0",
> +          UFS_MAX_NUM_LANES);
> +      return false;
> +    }
> +
>      return true;
>  }
>
> diff --git a/hw/ufs/ufs.h b/hw/ufs/ufs.h
> index 0014978322..592a428d7f 100644
> --- a/hw/ufs/ufs.h
> +++ b/hw/ufs/ufs.h
> @@ -122,6 +122,7 @@ typedef struct UfsParams {
>      uint32_t wb_min_size; /* WB Minimum allocation units */
>      uint32_t fault_inject_tag;
>      UfsFaultInjectMode fault_inject_mode;
> +    uint8_t num_lanes; /* Num Tx/Rx lanes reported to the host */
>  } UfsParams;
>
>  /*
>
> --
> 2.43.0
>
>

