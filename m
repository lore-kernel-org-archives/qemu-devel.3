Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8EC606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lzy4jQEk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xecp8-000131-BR; Fri, 18 Dec 2026 13:36:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xecp6-00012n-CR
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 13:36:56 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xecp2-00056O-TR
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 13:36:55 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8f156ce1844so1173334b3a.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 10:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797619011; x=1798223811; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mwTRlP/W9QEbbaHFnArlNZ4xlaVrFgkS1nID3wFSqgU=;
 b=Lzy4jQEkgNXw9XlLdQhu0/jTNryBXoZVnEcxE9P+c7GCS2uZrS+hPwbNJQf0dEUbb9
 k1KdzyVZRvsH8QWKNM8JcP8TGJhcHqv8NF77YGpJYuPC5+bMpOIA6R3famBBDFeG4N8/
 6OEiEWn+2n3xRroQvFOQCZA0JDcNxaHtohIJ8iGaDA1Ds7csMeU8Oek42IWNu/rE21oV
 szDfle90UvUKVhkGZwAJ5PEUX7BzrbPd621PuKWOBEEjI5xn7I6jZNzDgwqoMSHqbAEh
 4qojIl2RrzRN8SzE01XFWmLb7FtrShDGN0sGpSz5M2l1V2UV+KOJoAfrhiGNiy3pT/NT
 84Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797619011; x=1798223811;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mwTRlP/W9QEbbaHFnArlNZ4xlaVrFgkS1nID3wFSqgU=;
 b=bzbtTbRqAv73V9pkhtevOZD79q73DQ1jjfMil/0533aE7QvHxl91Lv/dlNTynNcEKu
 fS7U58yz+qBWPsFCqmzkRNgO+yH9FLVcwnMkVGYMuPIteUFwCo2pfAbaSudGF903q6lP
 MaA6eKIYOouWQyfa9oEmVJ6GsU26aYzIQql+7RwXskpFud1BrLdBhRWv7vhzQ2GpVyBO
 ERCHAPTx7jdH5HzdUi754FEgPHErTcqcG1TDAQe/7gPSywCF98gtBVMMwn97QvFUWgrs
 QbK272WnKvFj3XULZCWBbDLngv2hPtS5PRF0ziOvZxAXArdpPhAz0O5JrkqQkaVAYT43
 4wvA==
X-Forwarded-Encrypted: i=1;
 AL+hErGPa19Hz3pU7UdXUuziLRwpDshEyU5ovASWBmyN6INmEOtT4TUrfwP9/s/p0KEJ1nwWDJVps+4kMkye@nongnu.org
X-Gm-Message-State: AB4q+uEWwR+u3j7dfwaEEMp78OZvM/vD1A3j/iRLaSI4ne1yo17HQ5Gm
 4UL6tbqFsJNAGG/cVl16XfXYPUOW4sSRS7rMRCi9ADQom6wAkUCtk4r1
X-Gm-Gg: AZFdTZfA6mZwhPduexiMYbhO2yCthNw6MlyAWwcqfELhY02VS3geae0E//T+pWlx0T7
 VXkDQF6vghPQD5CiKjepwyf+Kqj+zZTyGyYsLfLDkpkjzOFeIN6lkd+DGgjWc4y/NS+KWAijoWa
 QUSVeAEvCWJ09vo1vtpfNFwMYoF3VTyNqDxcv5ymxdbYc6sfLWMA3ufDqL4ndg4lTutTRm0gBm4
 5vUK6YU0Qvjs95eLcTYbNB94FRIO4Zc0cUTTapg8ZBzaXEwkyV+Gw5I9HXgwBtWyjIk16fMmA/l
 MuG+Mm/VcHVOgtpEpFVXDrlynGbIXRNGYVMSkhqNol6SMGvnAgoXwDPaCbF9qAyHK9sR44L852I
 UHTylelJ1x7PdcY/S5vAtUCkxPNdrZS634eU8+c3b4LDqr7aKwlqeOrhWGrwJ0Owlnq6sQMyZa7
 DpsuPWuZrpX0Kno4cWXMFdiz3C2vUC7IprfM5WCVWIcnqqfFRDrK8Fx1Gh2OOxH2DeNIQnkPzgf
 XMqOpngpNezuqKzIdF49NbuVvI4PZP+RbzG6JhuRJqq5EOtGLinr0pp4idxxIwULrthkKyIffdK
 jvrlb8gX2Eh40w7BZU/YVflrdlTKcWgY/0qUr5VZH+A0h1SoSbEKiT4X1AmghKK8Ob0zF/FjqoV
 g7WV5
X-Received: by 2002:a17:90a:c09:b0:3b9:9dff:b5e8 with SMTP id
 98e67ed59e1d1-3b99dffb703mr1038662a91.48.1797619011387; 
 Fri, 18 Dec 2026 10:36:51 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98c4e290bsm2935917a91.2.2026.12.18.10.36.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:36:51 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 03:39:54 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 08/13] hw/cxl: Make media status check use correct
 state.
Message-ID: <ayV9-uHjyRwY-Vde@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-9-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-9-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=anisa.su887@gmail.com; helo=mail-pf1-x432.google.com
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

On Thu, Dec 03, 2026 at 02:01:18PM -0800, Jonathan Cameron wrote:
> The check on media status that is used to decide if a mailbox command
> can currently be run was not checking the state that we use to build
> the equivalent register. Make it do that.
> 
> Fixes: 75b800dd3bd8 ("hw/cxl/mbox: replace sanitize_running() with cxl_dev_media_disabled()")
> AI-used-for: Test that found the bug, understanding problem.
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Anisa Su <anisa.su@samsung.com>

> ---
>  include/hw/cxl/cxl_device.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
> index 3483148d4e..9cee352459 100644
> --- a/include/hw/cxl/cxl_device.h
> +++ b/include/hw/cxl/cxl_device.h
> @@ -429,7 +429,7 @@ static inline void __toggle_media(CXLDeviceState *cxl_dstate, int val)
>  
>  static inline bool cxl_dev_media_disabled(CXLDeviceState *cxl_dstate)
>  {
> -    uint64_t dev_status_reg = cxl_dstate->mbox_reg_state64[R_CXL_MEM_DEV_STS];
> +    uint64_t dev_status_reg = cxl_dstate->memdev_status;
>      return FIELD_EX64(dev_status_reg, CXL_MEM_DEV_STS, MEDIA_STATUS) == 0x3;
>  }
>  
> -- 
> 2.43.0
> 

