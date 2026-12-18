Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AAA606A338
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuZivC76
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xecuw-0001Rj-As; Fri, 18 Dec 2026 13:42:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xecuu-0001RI-Uj
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 13:42:56 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xecut-0002tq-CA
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 13:42:56 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-3874cf7625cso3108081eec.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 10:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797619374; x=1798224174; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RSapja4UvYtK5dyngOBaOtx8zKE91Sd2XDys2aNjJ4k=;
 b=xuZivC76nGmV+6tAoR/go9tzZDXHN+jPBvNRhhHGP3k+9i/8BQZaAPxsbAzu1kfdRU
 foBPGKmw2H7VplwKZ3vvlMNxPaHHPVXtPMQhYGAsNRRnUpFJDy+LNqXVeVA1qADIec5H
 XshUJVPM54BOsqaQk0e1k4kUXejxcy+mGgtr5I9xETNs/Mg+N/ioJh6w57ypCKb3VMJ+
 0uyfiy3Bu/crU7hj5k9Oqn8/XkR0hIQ/qKAhPec1fJs4LxdmE83kaKctwpbD9QTSPkED
 Lgv1V/JxNfjPnqA1T2nGY8niWh1RZURDI2VlkUh0Pl4J4S+XBD/JZBOV60wrGAq36UGX
 KdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797619374; x=1798224174;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RSapja4UvYtK5dyngOBaOtx8zKE91Sd2XDys2aNjJ4k=;
 b=JPtYSm7AcNB69rcAvVOLv+AqH2olmBG7L7WROD8s5ffo8wRs3hJtWfZx1vyhPlewNm
 kCJohpPZ6kWAL2oQL4/KZBDfSVHPY3wQk+PRuNbnwuD1wGOC8NjMh046a2QLM0DoN6od
 UWx8Hf9oqTvV51i/lxRh48k8RnToMHjmBTzj8XYt1Jq0vTLpbaNIjivoPsIA9jtT92+E
 2CJyVP2Fy8IEh4CJ5OTgHV0eAyvftlwBf1+Qhwhd/k3a8vA3aL0YuGnU4VF0lJ6epJ+k
 tpcR+PfLsPxxuYVZTxY577NwyLlMneVQ/IKQNR9wd3TVt5/sCuzQxsgrabR0JFJ2GQu9
 6s3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHZgFzwrekjOw1VMUtaQjh+VrPC6XiD7Jxe94RYnj/lov2ixBSlu5Dx+e2Q8kgujhihZUNDqCYF00JT@nongnu.org
X-Gm-Message-State: AB4q+uG102DM922fY/Wt5SI4nyn/ORyE56nbJvIgsQUDT8o/pZ2dPEs/
 Yxs8/3QF6jfkfChoRI3Z3LSawXuJWzFEPm+wsqM4CQYn/u3n+u/fvUKR
X-Gm-Gg: AZFdTZc5CdjW3pzrA26obYPq/XTHCJOjRsLouF/mFmA7pkEGyc1DDlRyMXO67DAwTrq
 oKdNkx77slZ3c1lM4E1dzcApM9xt0tQsgyVhWCYsabNO/4QqFEyLnvsNiaQp6UIuQbTHto3QS7U
 kb9mAInGzby0xxbnAVF583DEY4QzFCPIxDIlz1zXf1wMU+kZc2uiEDCVoCaLSPnPz506+Jr6srX
 v8Ufj5eDdCPfNV0Xa0uOYPPD8k4tPjTbZ7KBFua5xSQfQ3dh3LwZ+/+XHu/7hUEi+Ug93o3Kkyf
 B4Hqvhx6Eeln1FZt8P0eC6e4o43jl7ONDNSCIdy5wyV8ETT/G8bA8FXRtQPlw1OKxDLcmlVl4bO
 2i346jOA2ebmWP7sdE9KVXOFWT8zmlIogPwyWsGIYweMT9wQu9U4hZBHDWzi6N3hAJDsl895tgN
 n2+KVopvsp+ZR/jYAGjoXaL06RDZTgjS3F4WbPDae4Tkci1bD7T3hl636RwV0TlBiCZ8HRwMInp
 yiDv5OPt0vvrx7AH1JNrFqE6/W//KOttv+bAE+GDfL5+3iqhOXQ/XfV9TVbye9wjyRhMVgVGM9W
 TfFRf3bmCzLvN388YtQXv6gfeppR0lZPK15skkw1Ttuostx0hezIP++RAAj/Hlf7plyJtvTJhuN
 v7E9T
X-Received: by 2002:a05:7301:1984:b0:38a:7bc2:f802 with SMTP id
 5a478bee46e88-38a7bc2f886mr6370091eec.21.1797619373640; 
 Fri, 18 Dec 2026 10:42:53 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4bf343b5sm30618550eec.15.2026.12.18.10.42.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:42:53 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 03:45:56 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 09/13] hw/cxl: Stop GET_LSA trying to return more
 than the max response size
Message-ID: <ayV_ZHuXpVX91bgF@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-10-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-10-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=anisa.su887@gmail.com; helo=mail-dy1-x1333.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:01:19PM -0800, Jonathan Cameron wrote:
> This command has a variable length response and was missing a check for
> when more data was asked for than can sent in one go.  A well behaved OS
> would know that limit and not issue a GET_LSA that didn't fit but we need
> to defined against resulting buffer overrun if it did.
s/defined/defend

> 
> Fixes: 3ebe676a3463 ("hw/cxl/device: Implement get/set Label Storage Area (LSA)")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

one line below
Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index 9ec9d7e808..49e25ee1f0 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -2311,6 +2311,9 @@ static CXLRetCode cmd_ccls_get_lsa(const struct cxl_cmd *cmd,
>          *len_out = 0;
>          return CXL_MBOX_INVALID_INPUT;
>      }
> +    if (length > cci->response_payload_max) {
	   *len_out = 0;
> +        return CXL_MBOX_INVALID_INPUT;
> +    }
>  
>      *len_out = cvc->get_lsa(ct3d, payload_out, length, offset);
>      return CXL_MBOX_SUCCESS;
> -- 
> 2.43.0
> 

