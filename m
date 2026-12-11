Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C3A606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ecejZ/H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbyCx-00036S-SN; Fri, 11 Dec 2026 05:50:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xbyCk-00030T-Vt
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:50:23 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xbyCj-0005Xg-0j
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:50:22 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-3874cf36e63so1096736eec.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 02:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796986219; x=1797591019; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=F1eUQ+GddJmWw+maAAYLP1174w+2i1nLRM6z9oeMuks=;
 b=0ecejZ/HDxf9UjkeIpMR9J5+DVUgLG4cBtgiwZ0GN7PbIeG9U9p89gIk+lSbbpAA4H
 +R7ktwwaCi2+pQIXnjNu9Ry7NNrUUbnzDNaodTn6NySzsG5etETa2evkHnXKheLGoiIt
 eVN96N0lkI6h+c0SjDpmwUx/MHliFSDz9U4+5aAduyca1NcegT0puSNFkQjj0rRFNHmp
 4knegszkPFbmEUxrzW1xl7eDzcjWYc583mV4CnOk7kYdkd8PoAnkrhJUpHMyG2FjcUF/
 HQIgWCWdZBRNda32eo+Ooqqd9grzUVfaJR7xs2Efk/vPGxTz9gX6hKzU9o8uzXC64Wd0
 hyzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986219; x=1797591019;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=F1eUQ+GddJmWw+maAAYLP1174w+2i1nLRM6z9oeMuks=;
 b=AVXWbOi/HhvrbvK6CR826jVTyQAraaBlSdqX6K5IYoLYRN42YDorpnK4H/QHDygGnl
 2ocPflXt3IsPeSuA/WLrFVrG1JnIr9TeLOF5q3KKcpruPzyJl7JL2RTuX8x3hs76rcf8
 jtyldR5Pkorw7ijLr3WO0EEb9rjlRNCaKeH/SM5UZs96rb7XG3QGxX5p9ur5BXEFwtMW
 ASJ0ughEjqX6Cq+GsgJYYiVWWpHlhnCZpoyM5zfGSYaNfFFMqTLc2WgsfA4qvVo88agi
 f85fkgMXqXliqJccqm/hDEnl72Kz2dlOJ8OCFwLL8M7cCOksdAez0yirr9Kn1Wl6Nxe5
 HsKg==
X-Gm-Message-State: APuU4Z8cIyPv+c5sYO4q32fu6ZbCb55rxNUk5lRtI5YYNKijdZSfBtul
 ybu4q/+78W60/e0y4tzreI8em+OuzXNGiN7gPHn1lxqcbLvK3cuGDqHx
X-Gm-Gg: AZFdTZeyXDQ8iMASF9+hcVCqfCte4dXkuoFIbaDRyytRHAvMmssljb6Nu14VhclOYM1
 lgxopgKSPEEmEadZSkhibwWSDrww+DIXFlIL2vJ39CSzZ9iH+JpzKp0as61acZZZYLmRxVGwY5U
 3nmJWXrn8BSefvJ3UgDYZ0RWPNGqxEP+/ZBMkj4amPq+Vc553oL5L7ElJcRABWeruYzoLBYciTq
 voWX3/8cIN+087pI/h92puMv4z+6RLPZNMpZ7nCn2BRe1tecB1Az3/Ndhsx9ZfMu7CoNhkUYugw
 Va0OoEiN94GLo+nUUDxBQPMASGolg53vD5ofnPkc5lG1fJE78jG4iEE+OXJuhE2zLwOtBr02Z6l
 zvpXDOTm8FRYXCpaGCjJuYGdyIjP5XlDZUO9uKfQXyu14TiAp57p1B0hLx8VkjkEj2PEGARIBa3
 h3cYmzCEy4VN0697XvW2UON5v4Nl5ou5yst8wvnm4e80wOvIYA/VfdsdN7qroJSHMSHRFzDCZ6i
 43ocVdpbPKLYP7EJi2BSqIp7I28XDVCToS+15mG2ql54EoaH4YjN4Fa7Scm5nxK92vQUagfanKi
 +dMC1cnEH/MbHlFtA1eWcqyLmDQ9HO9JwJ2asOSXVQHK/3SkPWCSHIeC9biDHg==
X-Received: by 2002:a05:7301:4902:b0:386:fbc1:95ca with SMTP id
 5a478bee46e88-389e3683ff2mr2074852eec.33.1796986219133; 
 Fri, 11 Dec 2026 02:50:19 -0800 (PST)
Received: from [127.0.1.1] ([211.226.54.223]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e773cf8dsm4626229eec.4.2026.12.11.02.50.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:50:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] hw/ufs: Add minimal model for M-PHY TX/RX FSM states
From: Jeuk Kim <jeuk20.kim@gmail.com>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Jeuk Kim <jeuk20.kim@samsung.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 qemu-block@nongnu.org, mps@arvanta.net, tgamblin@baylibre.com, 
 j-young.choi@samsung.com
In-Reply-To: <20261129-ufs_fixes-v1-2-cd67a74b1ae3@oss.tenstorrent.com>
References: <20261129-ufs_fixes-v1-0-cd67a74b1ae3@oss.tenstorrent.com>
 <20261129-ufs_fixes-v1-2-cd67a74b1ae3@oss.tenstorrent.com>
Date: Fri, 11 Dec 2026 19:50:08 +0900
Message-Id: <179698620828.134616.2945254350226742377.b4-review@b4>
X-Mailer: b4 0.17-dev
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=jeuk20.kim@gmail.com; helo=mail-dy1-x1330.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a minimal model to track the M-PHY TX/RX_FSM_State so DME reads of
> it return a value other than 0 (DISABLED). The following 3 states (along
> with transitions between then) are modelled: DISABLED, HIBERN8 and SLEEP.
> 
> Some Linux drivers poll TX_FSM_STATE regularly (before/after
> hibernation) and expect to see something other than DISABLED. This
> spams the dmesg logs with prints like this. This patch gets rid of these
> prints.
> 
> [   25.827278] ufshcd-spacemit c0e00000.ufshc: ufs_spacemit_check_hibern8: invalid TX_FSM_STATE, lane0 = 0, lane1 = 0
> [   25.827327] ufshcd-spacemit c0e00000.ufshc: ufs_spacemit_check_hibern8 error
> 
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>  docs/system/devices/ufs.rst |  8 +++++---
>  hw/ufs/ufs.c                | 14 ++++++++++++--
>  hw/ufs/ufs.h                |  1 +
>  include/block/ufs.h         | 10 ++++++++++
>  4 files changed, 28 insertions(+), 5 deletions(-)
>
> diff --git a/docs/system/devices/ufs.rst b/docs/system/devices/ufs.rst
> index c493806d53..7f3dc0e5ff 100644
> --- a/docs/system/devices/ufs.rst
> +++ b/docs/system/devices/ufs.rst
> @@ -80,9 +80,11 @@ Limitations
>  ===========
>  
>  * UniPro and M-PHY are not modelled. Only the UIC commands needed for
> -  link startup, DME attribute access and hibernation are handled; DME
> -  reads return fixed values, and DME writes, power mode changes and
> -  hibernation do not change any link state.
> +  link startup, DME attribute access and hibernation are handled. Most
> +  DME reads return fixed values; and DME writes, power mode changes do
> +  not change any link state. M-PHY FSM state is modelled with 3 simple
> +  states (DISABLED, HIBERN8 or SLEEP) and DME reads for this return
> +  the current state.
>  * Only the ``QUERY TASK`` and ``ABORT TASK`` UTP task management
>    requests are supported; other task management functions such as
>    ``LOGICAL UNIT RESET`` return ``TASK MANAGEMENT FUNCTION NOT
> diff --git a/hw/ufs/ufs.c b/hw/ufs/ufs.c
> index 4a5b07b102..cfb449cf7a 100644
> --- a/hw/ufs/ufs.c
> +++ b/hw/ufs/ufs.c
> @@ -394,12 +394,16 @@ static void ufs_process_db(UfsHc *u, uint32_t val)
>  }
>  
>  /*
> - * Return canned PA layer attribute values. The emulated link has no PHY, so
> - * these are purely declarative: u->params.num_lanes in HS-Gear 4, FAST_MODE.
> + * Return canned PA layer attribute values, except for M-PHY FSM state
> + * which is tracked by u->mphy_fsm_state. The emulated link has no PHY,
> + * so these are purely declarative: u->params.num_lanes in HS-Gear 4, FAST_MODE.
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
> @@ -430,6 +434,7 @@ static void ufs_process_uiccmd(UfsHc *u, uint32_t val)
>          u->reg.hcs = FIELD_DP32(u->reg.hcs, HCS, DP, 1);
>          u->reg.hcs = FIELD_DP32(u->reg.hcs, HCS, UTRLRDY, 1);
>          u->reg.hcs = FIELD_DP32(u->reg.hcs, HCS, UTMRLRDY, 1);
> +        u->mphy_fsm_state = UFS_MPHY_FSM_SLEEP;
>          u->reg.ucmdarg2 = UFS_UIC_CMD_RESULT_SUCCESS;
>          break;
>      case UFS_UIC_CMD_DME_GET:
> @@ -457,11 +462,13 @@ static void ufs_process_uiccmd(UfsHc *u, uint32_t val)
>      case UFS_UIC_CMD_DME_HIBER_ENTER:
>          u->reg.is = FIELD_DP32(u->reg.is, IS, UHES, 1);
>          u->reg.hcs = FIELD_DP32(u->reg.hcs, HCS, UPMCRS, UFS_PWR_LOCAL);
> +        u->mphy_fsm_state = UFS_MPHY_FSM_HIBERN8;
>          u->reg.ucmdarg2 = UFS_UIC_CMD_RESULT_SUCCESS;
>          break;
>      case UFS_UIC_CMD_DME_HIBER_EXIT:
>          u->reg.is = FIELD_DP32(u->reg.is, IS, UHXS, 1);
>          u->reg.hcs = FIELD_DP32(u->reg.hcs, HCS, UPMCRS, UFS_PWR_LOCAL);
> +        u->mphy_fsm_state = UFS_MPHY_FSM_SLEEP;


Could HIBER_EXIT report STALL? PA_PWRMode is fixed at FAST_MODE,
and SLEEP is the low-speed idle state.

-- 
Jeuk Kim <jeuk20.kim@samsung.com>

