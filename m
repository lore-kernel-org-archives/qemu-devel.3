Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFC5606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huqstQgv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xef2N-0000Ic-8U; Fri, 18 Dec 2026 15:58:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xef2L-0000IR-TP
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:58:45 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xef2J-0006Js-Q0
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:58:45 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so1624061a91.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 12:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797627521; x=1798232321; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bLV9339OQ3djjdgvA3LbXbV+S8Mjl6eh8qovWRqWUZ8=;
 b=huqstQgvK8tNbSYJn6wUmUMLhYTtKBTU3h38h/J+2xvIT/EMsvx6dm+WAJH9YsIPaX
 ejoOjTbSKH5/lkKYi3u8EGWajdyHJQQTEygNb3TdF5Bv+npGA0suLNzy7TxO6YOqNHHX
 S7V4fYMqyoScC7mW3cqzAQ+2ZcdN9UbhxfeXzzsLScjxFZFMukbEmfyn0nrrKPkuwxeK
 0lXoNRI+L3OX2piozCRbYfr0vg/Hsjc23Jm4LVYDkVJq4rTjGc2cpMbu90i94CScQyOv
 mee2kmsjI8UJ/G/VzCol6S4ekJBWt+o/Ds/8Ep1DgZzz5O8N0Iup8IB7EAa6jbaFLBP3
 ZTNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797627521; x=1798232321;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bLV9339OQ3djjdgvA3LbXbV+S8Mjl6eh8qovWRqWUZ8=;
 b=HtBgyRBuxaJjW91+LIOFMa+nO/HLMChw3g9TAZKzlvTXNm2P6U/LIMCxIzj51/c5QK
 zWFg3qJ1LEvkzj4zHak7dq16+UECqAFp0nkQV8Ig3Jqf3KMqiYR5+5uCVjWdNU/t2/4E
 lsJ0izc2vGg7HcbpXsHpF3kkq3VCp3xBWWBkHLpMaYDPLUnR0v1iZKNnTvcY9RETcfpE
 7/uSqxpF+UoJbebcBUkhWXtepE8KpXtB8QJtxU8FIv2Off31SAZ0LWX+HDf5ZoBwvdAd
 yRccCV72ES04+OTSMveDdXkaDOWaW+R2aCEkc3+FuqtEzvEH7xdf2WMbzo1Ax6agWMyI
 edIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHpybGqba7MQDpS1ydrwl2vZbwug3vXhhontHgMBwojbH+N5LpL9ZJetYt/nGIU9yc9zgBr/VuqNi8g@nongnu.org
X-Gm-Message-State: AB4q+uEaS56hHCj5o0iDKM21k9HxJaMpb/AiYhUTFkwH/kmN51eQv/TS
 rEPTlI5olUJ4vMef9WlNM0zdNMQBemVrZv/APqMO9nB3w7HTXLQDZdwp
X-Gm-Gg: AZFdTZdHjjc9GfiNY/M7rb5ftn1KpbCIatOSPzV5G3AUCG1nSmYFa67f6UYha5DPG/c
 /tVtkMo3IuWd/3u2Vg0Jgyby9FFjE5yOUZxe2rgKsjCVcx9Be6Rod5kW1xPSAtuxv+0lefLT9Po
 lg0W8uoWHNtnWu0VnYPhkE6gtJ/s3vWu/v1aWFlh0QC2MC7SYOFzS7kEaJWvlPiGKl0YD1fa82r
 VscZa3w8LN1b38VmReomqIJTKApMTWG6Y4/WRzRkd71JRnThfr7RDc40UUWUqsnmKIOmR3MFt0h
 KoqjQW8b3xaieuer6rUnBdNyvLIoDJvKSVI3n6nmdDkRWsXK1PcfjHYElEbCcJoCL7Iigtinbiw
 2RwSCtcGjdrVCnQ6m+taeq3JGBq6WSYH6ttdHRVWoQDlrPxFm+nS8MCSsQOlOD8Qgc9or+rIVdU
 hYQQAGNKDmzyc8yMeJ4/0M9di+Ruv17meyMlgyGKdU5CkBbJsEJnsLaR/IfuR0utz+dA9T7bsgM
 E7NWrJmpBPQfj5sxdzgWQkV11LbT+SIXR8z6A41ZyGIPtw4CqGNlg+Ne73+XvD8hw5R5CxcVxWi
 pkGIlIEX2Scs5aHsGmiUKLt35gxZKYBF+PaW57bQ+3+ZsqMPdxxJBZm8FK/G83d9uasNMIAOu+P
 AymiI
X-Received: by 2002:a17:90b:1c04:b0:3b4:f457:9e5d with SMTP id
 98e67ed59e1d1-3b96fe6880fmr6075201a91.9.1797627521425; 
 Fri, 18 Dec 2026 12:58:41 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6a30c3fsm1025050a91.1.2026.12.18.12.58.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:58:41 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 06:01:44 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 12/13] hw/cxl: Fix return code for unsupported
 features selection value.
Message-ID: <ayWfOMUe1bHP97cV@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-13-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-13-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=anisa.su887@gmail.com; helo=mail-pj1-x1035.google.com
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

On Thu, Dec 03, 2026 at 02:01:22PM -0800, Jonathan Cameron wrote:
> Turns out there is a specific return code for this corner case. Only the
> current value of the feature is supported by QEMU today. So for any other
> value, return CXL_MBOX_UNSUPPORTED_FEATURE_SELECTION_VALUE.
> 
> Impact of this one is minor: wrong return code.
> 
> Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Anisa Su <anisa.su@samsung.com>

> ---
>  hw/cxl/cxl-mailbox-utils.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index b35113d8b1..3187adc311 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -1607,7 +1607,7 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>      }
>  
>      if (get_feature->selection != CXL_GET_FEATURE_SEL_CURRENT_VALUE) {
> -        return CXL_MBOX_UNSUPPORTED;
> +        return CXL_MBOX_UNSUPPORTED_FEATURE_SELECTION_VALUE;
>      }
>  
>      if (qemu_uuid_is_equal(&get_feature->uuid, &patrol_scrub_uuid)) {
> -- 
> 2.43.0
> 

