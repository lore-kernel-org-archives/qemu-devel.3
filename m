Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A7F606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3aiULti
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbyCp-00032J-CU; Fri, 11 Dec 2026 05:50:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xbyCj-00030J-KU
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:50:22 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xbyCh-0005XT-KL
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:50:21 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-389abda70cbso764085eec.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 02:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796986217; x=1797591017; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yqjpBjnDEW2WxUvihQeU0/w6KuGy3BiyHdh7IIMy7IM=;
 b=J3aiULtiLEkaemAloW4vv6DUSs7+rEDyAQHlRiVr9P+d0Fc9T0QEpKEKUPtcAVgp95
 Llb2K/ypAWo0r/eJ4Ttms3Wp501bu05mzP/PGEb32paH2tnxxZVn6fb3DG9gyMLcaxcZ
 HFGQITtlpHHYRc4cbq8iWf1tw7NN1F/yy/eNOzJO5bl5XRt9bPQwYoOQMqw3Ieybs1r0
 AC0EX1HgZwAJpMjgeL1NmSWiOF3rldFV2VzFRWCvhRGcdZaYuFxJAQMAY/jXWBUVZ8gq
 Ntqg6mUn5zGbtM4TuM46ZqUti1fBrDs+I3mEEoqOhlwfz201/HMa+/3NZVCRYEXRWoMc
 9C7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986217; x=1797591017;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yqjpBjnDEW2WxUvihQeU0/w6KuGy3BiyHdh7IIMy7IM=;
 b=TlduR2IvLqPTqIUiQuxDvgDYZQLYm2+z0N95euY6ec8GQCy6Z/Z7mxr5w1W7awTt4f
 2CB+LM5XGeKuz7U9S4MJdAN6/clqs/x5O8Ox5bEGiZAb77yZc8pakHVQdJOnrtIkNu4D
 XmvdxOD5sfpr6Ae6+jwjJvfMbY5QAO7CfPhyhzmHViC8zLI3qk2HX4zSHTOetazrI34B
 zZPKmRJ72xCXrA3b4NUR1HfkgZFhgDc9mNSFxwUlrPknw1QcE/jGfl+h3M8IpLxQb8D2
 8PC/H9IGo4exJIwMN0gZ8p/BA0HdJT4jK5UYdqe9mUM6KPd+puVoU8KIpUaBYhVkaQL4
 xP8A==
X-Gm-Message-State: APuU4Z96zWvAoiPjeI8yV5vUspEDEOMTn4lYHIajcyHAxw3PysWLbFBM
 jGxn7di9JELLaCNSapIWxfJ7sp04d+d9L30TcUNQCB/EMeWnFbHNGOrh
X-Gm-Gg: AZFdTZdIhBRVUoOatK90xYheWKn8uuIUiYrG12OIl0lnMqPOD/V9K2OPIUk6phHCrdT
 JA0V4EbaUrO9DKILZFIdjTkHNVH17rF4lD6kRssde6xgfNCtIpQq+5i+291T88OCXAFdlQyYtw1
 pNkKG3LDb95Pt6l9aDUCd/CMOopQ6HXTVEVkwrhOl1Xi0MUPSzNVB0NVmZU7SQkvbejoRNwb9uw
 wZMj9rG9cY05ZA+jXH+VjhfsKD7DBAXzaoFMQw2UJE9S20AGEzZ6oIT/flyqflQPBqf++uYXty1
 QB8k6/zThszFuiZxYDA+pg7LBVkwD7SaY9aEP1beQZkZSzVFx3XxSCpf9G7hFP54CBajpTZ2l/T
 sk82k9b/w0n8pbq5e8PjbLhPnVIdRylK6hkwQCINNq7/LKWab1GgB6ot21wx9sdfDo8+Y6bkJk5
 sprIxlcRgXj4tIZmTdFFnJW99du4NprSIhyhLrFUK/JcWWJP/5cV8Szx9ecVK+PNIW6IHSEaL9A
 WI2JvvpOST0c4S+gbVMgwqkWxB2Ar+SrIpVwS2qmiIda+gY7xFndNOaiOZ2e9SbzhnfOkwSmSGz
 keE2VXS4J76OVI/wBHGYkkc2Z4uwe0+b/td1xGMTX3zBsD2vT1AilQ2EPEhWrvM=
X-Received: by 2002:a05:7300:7c01:b0:385:5b47:8aad with SMTP id
 5a478bee46e88-389e361d641mr2071106eec.19.1796986216481; 
 Fri, 11 Dec 2026 02:50:16 -0800 (PST)
Received: from [127.0.1.1] ([211.226.54.223]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e773cf8dsm4626229eec.4.2026.12.11.02.50.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:50:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] hw/ufs: Make num rx/tx lanes reported to the guest
 configurable
From: Jeuk Kim <jeuk20.kim@gmail.com>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Jeuk Kim <jeuk20.kim@samsung.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 qemu-block@nongnu.org, mps@arvanta.net, tgamblin@baylibre.com, 
 j-young.choi@samsung.com
In-Reply-To: <20261129-ufs_fixes-v1-1-cd67a74b1ae3@oss.tenstorrent.com>
References: <20261129-ufs_fixes-v1-0-cd67a74b1ae3@oss.tenstorrent.com>
 <20261129-ufs_fixes-v1-1-cd67a74b1ae3@oss.tenstorrent.com>
Date: Fri, 11 Dec 2026 19:50:08 +0900
Message-Id: <179698620828.134616.4073857072825730109.b4-review@b4>
X-Mailer: b4 0.17-dev
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=jeuk20.kim@gmail.com; helo=mail-dy1-x132c.google.com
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

> Some SoCs have UFS controllers that support more than 1 Tx/Rx
> lane. A property in the DT node for the UFS controller
> "lanes-per-direction" specifies the value, and Linux checks value
> against what the controller returns. This check errors out in QEMU
> because the UFS implementation always returns 1.
> 
> [    1.644609] scsi host0: ufshcd
> [    1.656590] ufshcd-spacemit c0e00000.ufshc: Tx lane mismatch [config,reported] [2,1]
> [    1.657073] ufshcd-spacemit c0e00000.ufshc: link startup failed -67
> [    1.660505] ufshcd-spacemit c0e00000.ufshc: error -ENOLINK: Initialization failed with error -67
> [    1.661176] ufshcd-spacemit c0e00000.ufshc: probe with driver ufshcd-spacemit failed with error -67
> 
> Add a "num-lanes" qdev property to the ufs controller to make this value
> configurable.
> 
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>  docs/system/devices/ufs.rst |  3 +++
>  hw/ufs/ufs-pci.c            |  1 +
>  hw/ufs/ufs-sysbus.c         |  1 +
>  hw/ufs/ufs.c                | 17 ++++++++++++-----
>  hw/ufs/ufs.h                |  1 +
>  5 files changed, 18 insertions(+), 5 deletions(-)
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
> +  Number of Rx/Tx lanes supported by the controller advertised to the guest.
> +
>  Logical Unit Properties
>  =======================
>  
> diff --git a/hw/ufs/ufs-pci.c b/hw/ufs/ufs-pci.c
> index 8a2268f11f..f582b9baf4 100644
> --- a/hw/ufs/ufs-pci.c
> +++ b/hw/ufs/ufs-pci.c
> @@ -79,6 +79,7 @@ static const Property ufs_pci_props[] = {
>                         ufs.params.fault_inject_mode,
>                         UFS_FAULT_INJECT_ABORT_SUCCESS,
>                         ufs_prop_fault_inject_mode, UfsFaultInjectMode),
> +    DEFINE_PROP_UINT8("num-lanes", UfsPciState, ufs.params.num_lanes, 1),
>  };
>  
>  static const VMStateDescription ufs_pci_vmstate = {
> diff --git a/hw/ufs/ufs-sysbus.c b/hw/ufs/ufs-sysbus.c
> index 7e85d8fc4c..1554cf1cc6 100644
> --- a/hw/ufs/ufs-sysbus.c
> +++ b/hw/ufs/ufs-sysbus.c
> @@ -52,6 +52,7 @@ static const Property ufs_sysbus_props[] = {
>                         ufs.params.fault_inject_mode,
>                         UFS_FAULT_INJECT_ABORT_SUCCESS,
>                         ufs_prop_fault_inject_mode, UfsFaultInjectMode),
> +    DEFINE_PROP_UINT8("num-lanes", SysbusUfsState, ufs.params.num_lanes, 1),
>  };
>  
>  static const VMStateDescription ufs_sysbus_vmstate = {
> diff --git a/hw/ufs/ufs.c b/hw/ufs/ufs.c
> index 3de67831ea..4a5b07b102 100644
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
> - * Return canned PA layer attribute values. The emulated link has no PHY,
> - * so these are purely declarative: a single lane in HS-Gear 4, FAST_MODE.
> + * Return canned PA layer attribute values. The emulated link has no PHY, so
> + * these are purely declarative: u->params.num_lanes in HS-Gear 4, FAST_MODE.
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
> @@ -434,7 +435,7 @@ static void ufs_process_uiccmd(UfsHc *u, uint32_t val)
>      case UFS_UIC_CMD_DME_GET:
>      case UFS_UIC_CMD_DME_PEER_GET:
>          attr_id = (u->reg.ucmdarg1 >> 16) & 0xFFFF;
> -        u->reg.ucmdarg3 = ufs_uic_dme_get_value(attr_id);
> +        u->reg.ucmdarg3 = ufs_uic_dme_get_value(u, attr_id);
>          u->reg.ucmdarg2 = UFS_UIC_CMD_RESULT_SUCCESS;
>          break;
>      case UFS_UIC_CMD_DME_SET:
> @@ -3042,6 +3043,12 @@ static bool ufs_check_constraints(UfsHc *u, Error **errp)
>          return false;
>      }
>  
> +    if (u->params.num_lanes > UFS_MAX_NUM_LANES) {


Could we reject `num-lanes=0` here so that only 1 and 2 are accepted?

-- 
Jeuk Kim <jeuk20.kim@samsung.com>

