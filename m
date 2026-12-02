Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFC4606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9NRsUK/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYrH5-0003MY-PQ; Wed, 02 Dec 2026 15:49:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xYrH3-0003MJ-QK
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:49:57 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xYrH2-0004nK-BW
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:49:57 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8a06e79e152so6586607b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796244594; x=1796849394; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ByKWyc48pWurr2Vq354gDdwGKmw3UEllfi9xJgn3ghU=;
 b=n9NRsUK/Ty58JHol9eQZJAh+YlOUbLGGQRgcIQNYzZofLa7dHPuwuOHICWHOVdoDm5
 TWhJGIeMrygHoJ3ZNYNdM5KfqKiwlxmXDXUrFmzrzPUqteOvzENSRGsRgNP1GMNy0IqU
 tW6QFEHVOxYf7dGiOUYZ+D9GK1JQNcO1v2PtzC8jOqxmt80Zt+alD5TQ32awgQj4vgIu
 J8js4SIwmoLukLhxu62/46PGarOw0HfMFvdIViwnH2lEzLT/6BLPJm7CTyWb59FrX7ni
 Mwv/iMYKxtLbfxBhg6SK9j6n3ztGKUeM/7z2r31l6lhm4bHn+Y0xiUJANjl3CHtFamEE
 kNIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244594; x=1796849394;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ByKWyc48pWurr2Vq354gDdwGKmw3UEllfi9xJgn3ghU=;
 b=NX38cymQj62H4IoCApN88i5XhCjEl7dNtDRQI7c33OJD2whJXx4VwTjGgbymp7Sxwn
 rzxWfGueXP3MnbnB+HqgTcUhKf2livwthHQX7S7n69tlMnaP6rLGAH7//d33tLu1AEnN
 cgrUOas/n1zLcbH0ygECufxTT1aU+C/be03LNsizKItLsy71ejgy1g1VQzIcl412bqah
 LzMD0JO3JhZDjwVBv6joYUJKSVPL7G0y9dBkB5zdg+uA6nhDSoR/1CanC2ymFftvLhi7
 J4+l0an0FJJEuJUKxdemsAFwiLItWO6hUaj2E/9RDdBhip2DA1+xKpImD14CiTIGRgL7
 IlnQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE+e03D4NJn6kmhmEhLdhaHiSecV+Xayi/hyDpEoylZ0sMVCKo07RcaT9p6tUwcj5uKjW82khRgj8Qu@nongnu.org
X-Gm-Message-State: APuU4Z9LGbisa5mSZJpC69Iqypu4rfMvs211OD1QV7h6g17Js7XXfr8f
 cJEz2wfZdzMJ/L0mNmJfsX7tULzU+AFE9cb8v/zBq6dJUdBetn++gJtAgtqCWfyM
X-Gm-Gg: AZFdTZcM1n6/4tUIkmxq0blLPUkbsNS5VMmEslOque9uTDi5KUFd3mXiuWuUgvkhhnq
 KCgsZaEiiMU5GlfZQcv0FlyuMnaEGnR+zndZQSswG1ERazBX2wtA7uXHP2WIEU85F979PTcAqgd
 p6yDJmvpv8h279fPCise+lnY7oqneclngx9XHL9cqG+o+x/6Mr8RehmZv49/ozdoaHhWMOxxcc3
 JwUyo8G9FJNeVGaV2mNUP4Jbg5h3f5D+sRI0VKy4peSqZX3L8axOA6HclyDzwZRB74JtfAPk+iF
 BGJal3+QoorijtRsjK80vHRtJ47DMw/zWazPqBIFLbplO7a7633Rn97xhXsvuNAhiyZCN4iu3ti
 NpFvxhjCVrKSxr7dTbZygIj1aCP0n0SJnWDwevTVfUvymqEoxFxokOlJ4TPYBk0gQFTdvo0X4WQ
 T1XwYQUPAZ9oSXnm7g+E+hsBnzLotsPgzpgli0vYxDqYP1EFqaKvvJXWLJDAXn4p4Rkp1ODQ/xs
 ys4Pfj4CgqP2W1B01sWxFg0dpTGr7SLvOjKgzOnwgWh99QKnShzFAX2MhwOnRBNsFaaxDG83hrJ
 KIQ3ixLSt+OYv9Rb1vSQZJ/m+Q==
X-Received: by 2002:a05:6372:a70f:b0:3f7:b6c5:bc64 with SMTP id
 adf61e73a8af0-4014e15fa3emr37473266637.79.1796244594455; 
 Wed, 02 Dec 2026 12:49:54 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cea7c29sm22373763a12.1.2026.12.02.12.49.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:49:54 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Thu, 3 Dec 2026 05:51:49 +0900
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: mst@redhat.com, jic23@kernel.org, junjie.cao@linux.dev,
 qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 1/4] hw/cxl: Use runtime for bg cmd running semantics
Message-ID: <axCE5Q0HCKkSX4E-@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
 <20261130154517.3480390-2-dave@stgolabs.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130154517.3480390-2-dave@stgolabs.net>
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=anisa.su887@gmail.com; helo=mail-pf1-x42f.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 07:45:14AM -0800, Davidlohr Bueso wrote:
> The current check incorrectly misses the 0% case, which semantically
> can either be not running or one that just started. The runtime
> is a better way to check for 0%, 100% or aborted. This is currently
> benign in the kernel equivalent without cancel support.
> 
> Fixes: 98cbac128f1c ("hw/cxl: Support aborting background commands")
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>

LGTM. Might be worth mentioning the mailbox command Background Operation
Status also uses cci->bg.runtime to return the status, so this would be
consistent with that, if there is a v2. But not worth v2 on its own.

Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-device-utils.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
> 
> diff --git a/hw/cxl/cxl-device-utils.c b/hw/cxl/cxl-device-utils.c
> index e150d7445762..add0ab615976 100644
> --- a/hw/cxl/cxl-device-utils.c
> +++ b/hw/cxl/cxl-device-utils.c
> @@ -95,13 +95,10 @@ static uint64_t mailbox_reg_read(void *opaque, hwaddr offset, unsigned size)
>          }
>          if (offset == A_CXL_DEV_MAILBOX_STS) {
>              uint64_t status_reg = cxl_dstate->mbox_reg_state64[offset / size];
> -            int bgop;
>  
>              qemu_mutex_lock(&cci->bg.lock);
> -            bgop = !(cci->bg.complete_pct == 100 || cci->bg.aborted);
> -
>              status_reg = FIELD_DP64(status_reg, CXL_DEV_MAILBOX_STS, BG_OP,
> -                                    bgop);
> +                                    !!cci->bg.runtime);
>              cxl_dstate->mbox_reg_state64[offset / size] = status_reg;
>              qemu_mutex_unlock(&cci->bg.lock);
>          }
> -- 
> 2.39.5
> 

