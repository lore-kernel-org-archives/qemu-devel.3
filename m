Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED4D606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzAOX/2y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc50x-0007HU-7O; Fri, 11 Dec 2026 13:06:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xc50v-0007Gs-FJ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:06:37 -0500
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xc50r-0003nw-KZ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:06:37 -0500
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c55ae474103so198528466b.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 10:06:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797012392; cv=none;
 d=google.com; s=arc-20260327;
 b=snR00bH1Gocdc/XAIXb8F9TvHYl6Q3CyAbj2lCz9alnJeUi7DKmEmL0MnHxEGQG6GS
 DXpPnXEJjyIpfqmBNlhoyKBwqshtJJAV6NYVZ2hBHB7RGFKMsVKOoAf4eF5J5HfS2R4U
 I3j0mcFrs8tMl82NSrC6sL9ejc0IxnWW7zGObQdqlukBVk2j+ulV5mS9amBW1DB2pfxo
 z6BqkU7g0FGuLDvWKKgUuFmfyoNqmjSEK4TF3DDBW3OT++SkuJOej2kpAV/DLeBc7YjV
 pd3Q79OuxqcxcbtIKaZJe+14sZ3BaIWuwHgSzp79JYqvVh+r2dAS5kl3XEpx7RMFK+bv
 DngQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=UNbmLT3PqSaGHfn/dy92RLBBSnu2kQns7wZVVbeOVIo=;
 fh=y93JZc9BDAfsc+rtvFQiFB3mhxK9KEmiKCobMpQIn2E=;
 b=iijbSsnGW5RjlfY8BvNOAkemXo2doSgwMdi7PAJX2HhsgSRgdoGpN5/vCwmSOpu4mO
 mM8e9wtd8d8mhyxknD3g5i5Ev6t+ya62hs8rd7hGTnPstgZZDLPEZGhBXpyRviFwXgKQ
 X0UaRmZ1mm5lyGlmucq04n0XpwUekB8YoUUh/btSIUMI42sB4FfY27Gt8Yu6VUA6je1E
 Zb4WIBEVMsNp+GVRO8JfrFFWi5/EpBy08ZH230szUKIyLc9Vns0Zb1sb2Ga6EgJYLurC
 3Mu5eXxigOqLzsV24hIq7JC5MWLa5nhvWtiIbNpQ9MNq/c7uAykDsqb40JFHVvZHvMyQ
 ZYGA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797012392; x=1797617192; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UNbmLT3PqSaGHfn/dy92RLBBSnu2kQns7wZVVbeOVIo=;
 b=qzAOX/2yX/yfV8gG6F8683HyqABoUd1QPRtdZlk+knzKbK7iQx9Gfa700pyCiL3vJZ
 d3uExLF7YJu4jXxIMCpQkHjLWEIoP3QUW4CpXYd/irYFzu5aGNFTiX+LHqlN/IHA8DVM
 hgyppBZb0UU1qoHSp8+jBAmH8OBb3e6z7UsxqTqh3ruIX7C3kvXUn7Tvmza/D2aYj+gL
 V+m6CEY2nCeZFS5x6KrJ0hvkEq41IpKNDhwJsYDddDat7kW9cZPm33yfFkO9WdoEwZtS
 bn8P/VzOQKJin+W+0qRCRZn/vkkAXvl2o9+vp8nxtLXUq/1DIk8QN7jDeF/YPg65ZqXL
 Wa2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797012392; x=1797617192;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UNbmLT3PqSaGHfn/dy92RLBBSnu2kQns7wZVVbeOVIo=;
 b=SLD7UyyXD648+rTcDdACe8GIYCHaKhnCEIC/JNqtcKyaQamK52j7mWOe7LeMBIJBY7
 CEJUXMU4Xqw8NKjYUoxjFDNv19dL7t2nOKFXgIEZ6pvtF0tEtTa//b1sI/FHilS+q4S8
 V+wVvUc0ZsBJjlfGDN9ZbwChv062EWu17BgRUE5DVxkcxcinqDiDpRWmpYIeP7D5hSzL
 AEElkd/HLY19/0IL72++f2PhFUIK91RJM5M2vdCYR6GyFmNHaY+0gIWlZlisO6oeRtn/
 FmkRReNityOqpHxDWP5enYPa63yKx/EK2WQEcv/JsXEyqRuawZbJeDm3uMItMwCKP2ZR
 PSXw==
X-Gm-Message-State: AB4q+uH61rR0Nci7teKmMEjekkQAitiB5Fdey194Mm9BS8zYqNvz3ewK
 lBC+bk/OzreCnH2OijKYtmLu0cPDHxmtWrsKt31Za98RUnK+6H5a6cvgOrnAiJA2rmmlcVLM6Sh
 lmJuErPgFC+d1yUG3hmS5pkKXgkIwCBs=
X-Gm-Gg: AZFdTZc04qYINsIfqLs4XJh+rvreCXPWzrsFpxHvo2GPm2PB9YBiVcuJpi0nyMwbDhY
 AfjjiGQqBi55bLwMRrDqjLBcxXxS9Q4KX5aKLNICadiy/jpOJhLOzPLiaQTznAcSgDXiBbyx/j2
 1TkY2MiGFodwaUdA03c0ndBEuqZnIfNGNNZSWlVxywN7zS+nyhEs9Dd05iFcfzsfPRPKX0E/WBd
 Aql9DSJ31D9NBiJhBb/g2VCGYVEtrOzfZdxhN7ZatsFjtKZC31yPgBy/vJ3wjOWyfWs0hmGCus7
 5Drd0loDrJs7xg3zUadT0lsGLVoKgfKtB93QqISFTGB9HCsXxIk3b4GLBaqkLiBM8PGiWECBXpy
 26gltzt9dXEf4gEKIKNoa/8tV6OH10+YJTyCUdF260x+xDA8bjIEFh20zcKyKgWlTROOrHNz17E
 UldW9LfLCt2+15ZVOxBYn1toTWwBnkvIpfQBZ4oiGbM80b4YrWCl0f
X-Received: by 2002:a17:907:3e0e:b0:c55:8c17:377d with SMTP id
 a640c23a62f3a-c55d0cd33a1mr248890466b.4.1797012391463; Fri, 11 Dec 2026
 10:06:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-ufs_fixes-v2-0-ca94b09a3f76@oss.tenstorrent.com>
 <20261211-ufs_fixes-v2-2-ca94b09a3f76@oss.tenstorrent.com>
In-Reply-To: <20261211-ufs_fixes-v2-2-ca94b09a3f76@oss.tenstorrent.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 12:06:18 -0600
X-Gm-Features: Aa3M54r5oqurQho4C__lgQq2WVEyTguYxLXMZb1KiaCe9xeEy-c4Os-j99WiMyE
Message-ID: <CAHDi9tptzcVKcwLxZ0vLMbWFWh-NK1N8GM1Y_-GS90Lo4v2DfA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] hw/ufs: Add minimal model for M-PHY TX/RX FSM
 states
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Jeuk Kim <jeuk20.kim@samsung.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, mps@arvanta.net, 
 tgamblin@baylibre.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x634.google.com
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

Minor typo in the commit message ("between then" -> "between them").

ufs qtests pass on riscv64 :)

Reviewed-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

(Adding qtest coverage for these M-PHY FSM transitions would also be
nice as a follow-up.)

El vie, 11 dic 2026 a la(s) 11:10=E2=80=AFa.m., Anirudh Srinivasan
(asrinivasan@oss.tenstorrent.com) escribi=C3=B3:
>
> Add a minimal model to track the M-PHY TX/RX_FSM_State so DME reads of
> it return a value other than 0 (DISABLED). The following 3 states (along
> with transitions between then) are modelled: DISABLED, HIBERN8 and STALL.
>
> Some Linux drivers poll TX_FSM_STATE regularly (before/after
> hibernation) and expect to see something other than DISABLED. This
> spams the dmesg logs with prints like this. This patch gets rid of these
> prints.
>
> [   25.827278] ufshcd-spacemit c0e00000.ufshc: ufs_spacemit_check_hibern8=
: invalid TX_FSM_STATE, lane0 =3D 0, lane1 =3D 0
> [   25.827327] ufshcd-spacemit c0e00000.ufshc: ufs_spacemit_check_hibern8=
 error
>
> Tested-by: Milan P. Stani=C4=87 <mps@arvanta.net>
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>  docs/system/devices/ufs.rst |  8 +++++---
>  hw/ufs/ufs.c                | 14 ++++++++++++--
>  hw/ufs/ufs.h                |  1 +
>  include/block/ufs.h         | 10 ++++++++++
>  4 files changed, 28 insertions(+), 5 deletions(-)
>
> diff --git a/docs/system/devices/ufs.rst b/docs/system/devices/ufs.rst
> index c493806d53..56478e536a 100644
> --- a/docs/system/devices/ufs.rst
> +++ b/docs/system/devices/ufs.rst
> @@ -80,9 +80,11 @@ Limitations
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
>  * UniPro and M-PHY are not modelled. Only the UIC commands needed for
> -  link startup, DME attribute access and hibernation are handled; DME
> -  reads return fixed values, and DME writes, power mode changes and
> -  hibernation do not change any link state.
> +  link startup, DME attribute access and hibernation are handled. Most
> +  DME reads return fixed values; and DME writes, power mode changes do
> +  not change any link state. M-PHY FSM state is modelled with 3 simple
> +  states (DISABLED, HIBERN8 or STALL) and DME reads for this return
> +  the current state.
>  * Only the ``QUERY TASK`` and ``ABORT TASK`` UTP task management
>    requests are supported; other task management functions such as
>    ``LOGICAL UNIT RESET`` return ``TASK MANAGEMENT FUNCTION NOT
> diff --git a/hw/ufs/ufs.c b/hw/ufs/ufs.c
> index 357f0d14df..d8371c65cf 100644
> --- a/hw/ufs/ufs.c
> +++ b/hw/ufs/ufs.c
> @@ -394,12 +394,16 @@ static void ufs_process_db(UfsHc *u, uint32_t val)
>  }
>
>  /*
> - * Return canned PA layer attribute values. The emulated link has no PHY=
, so
> - * these are purely declarative: u->params.num_lanes in HS-Gear 4, FAST_=
MODE.
> + * Return canned PA layer attribute values, except for M-PHY FSM state
> + * which is tracked by u->mphy_fsm_state. The emulated link has no PHY,
> + * so these are purely declarative: u->params.num_lanes in HS-Gear 4, FA=
ST_MODE.
>   */
>  static uint32_t ufs_uic_dme_get_value(UfsHc *u, uint16_t attr_id)
>  {
>      switch (attr_id) {
> +    case UFS_ATTR_MPHY_TX_FSM_STATE:
> +    case UFS_ATTR_MPHY_RX_FSM_STATE:
> +        return u->mphy_fsm_state;
>      case UFS_ATTR_PA_AVAILTXDATALANES:
>      case UFS_ATTR_PA_AVAILRXDATALANES:
>      case UFS_ATTR_PA_CONNECTEDTXDATALANES:
> @@ -430,6 +434,7 @@ static void ufs_process_uiccmd(UfsHc *u, uint32_t val=
)
>          u->reg.hcs =3D FIELD_DP32(u->reg.hcs, HCS, DP, 1);
>          u->reg.hcs =3D FIELD_DP32(u->reg.hcs, HCS, UTRLRDY, 1);
>          u->reg.hcs =3D FIELD_DP32(u->reg.hcs, HCS, UTMRLRDY, 1);
> +        u->mphy_fsm_state =3D UFS_MPHY_FSM_STALL;
>          u->reg.ucmdarg2 =3D UFS_UIC_CMD_RESULT_SUCCESS;
>          break;
>      case UFS_UIC_CMD_DME_GET:
> @@ -457,11 +462,13 @@ static void ufs_process_uiccmd(UfsHc *u, uint32_t v=
al)
>      case UFS_UIC_CMD_DME_HIBER_ENTER:
>          u->reg.is =3D FIELD_DP32(u->reg.is, IS, UHES, 1);
>          u->reg.hcs =3D FIELD_DP32(u->reg.hcs, HCS, UPMCRS, UFS_PWR_LOCAL=
);
> +        u->mphy_fsm_state =3D UFS_MPHY_FSM_HIBERN8;
>          u->reg.ucmdarg2 =3D UFS_UIC_CMD_RESULT_SUCCESS;
>          break;
>      case UFS_UIC_CMD_DME_HIBER_EXIT:
>          u->reg.is =3D FIELD_DP32(u->reg.is, IS, UHXS, 1);
>          u->reg.hcs =3D FIELD_DP32(u->reg.hcs, HCS, UPMCRS, UFS_PWR_LOCAL=
);
> +        u->mphy_fsm_state =3D UFS_MPHY_FSM_STALL;
>          u->reg.ucmdarg2 =3D UFS_UIC_CMD_RESULT_SUCCESS;
>          break;
>      default:
> @@ -1154,11 +1161,13 @@ static void ufs_write_reg(UfsHc *u, hwaddr offset=
, uint32_t data, unsigned size)
>          if (!FIELD_EX32(u->reg.hce, HCE, HCE) && FIELD_EX32(data, HCE, H=
CE)) {
>              u->reg.hcs =3D FIELD_DP32(u->reg.hcs, HCS, UCRDY, 1);
>              u->reg.hce =3D FIELD_DP32(u->reg.hce, HCE, HCE, 1);
> +            u->mphy_fsm_state =3D UFS_MPHY_FSM_HIBERN8;
>          } else if (FIELD_EX32(u->reg.hce, HCE, HCE) &&
>                     !FIELD_EX32(data, HCE, HCE)) {
>              ufs_hce_reset(u);
>              u->reg.hcs =3D 0;
>              u->reg.hce =3D FIELD_DP32(u->reg.hce, HCE, HCE, 0);
> +            u->mphy_fsm_state =3D UFS_MPHY_FSM_DISABLED;
>          }
>          break;
>      case A_UTRLBA:
> @@ -3129,6 +3138,7 @@ static void ufs_init_hc(UfsHc *u)
>      memset(&u->reg, 0, sizeof(u->reg));
>      memset(&u->mcq_reg, 0, sizeof(u->mcq_reg));
>      memset(&u->mcq_op_reg, 0, sizeof(u->mcq_op_reg));
> +    u->mphy_fsm_state =3D UFS_MPHY_FSM_DISABLED;
>      cap =3D FIELD_DP32(cap, CAP, NUTRS, (u->params.nutrs - 1));
>      cap =3D FIELD_DP32(cap, CAP, RTT, 2);
>      cap =3D FIELD_DP32(cap, CAP, NUTMRS, (u->params.nutmrs - 1));
> diff --git a/hw/ufs/ufs.h b/hw/ufs/ufs.h
> index 592a428d7f..0dcd9b00f0 100644
> --- a/hw/ufs/ufs.h
> +++ b/hw/ufs/ufs.h
> @@ -181,6 +181,7 @@ typedef struct UfsHc {
>      UfsParams params;
>      uint32_t reg_size;
>      UfsRequest *req_list;
> +    uint8_t mphy_fsm_state; /* Tracks M-PHY FSM State */
>
>      UfsLu *lus[UFS_MAX_LUS];
>      UfsLu report_wlu;
> diff --git a/include/block/ufs.h b/include/block/ufs.h
> index f4a3371bce..5713b7283a 100644
> --- a/include/block/ufs.h
> +++ b/include/block/ufs.h
> @@ -656,6 +656,16 @@ enum {
>  #define UFS_ATTR_PA_MAXRXPWMGEAR 0x1586
>  #define UFS_ATTR_PA_MAXRXHSGEAR 0x1587
>
> +/*
> + * MIPI M-PHY status attribute IDs accessed via DME_GET
> + */
> +#define UFS_ATTR_MPHY_TX_FSM_STATE 0x41
> +#define UFS_ATTR_MPHY_RX_FSM_STATE 0xC1
> +
> +#define UFS_MPHY_FSM_DISABLED 0
> +#define UFS_MPHY_FSM_HIBERN8 1
> +#define UFS_MPHY_FSM_STALL 3
> +
>  /*
>   * Request Descriptor Definitions
>   */
>
> --
> 2.43.0
>
>

