Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2657B606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 01:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6gn9Z4G
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0RQ-00017U-Eo; Wed, 16 Dec 2026 20:37:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xe0RM-000175-JQ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 20:37:52 -0500
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xe0RG-00087U-Im
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 20:37:52 -0500
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-1b5d5f3d5b8so210422c88.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 17:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797471464; x=1798076264; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aC9GlGEReCqCpK+244r0Bw4X8zT/d5F7QNTvEyv9kRk=;
 b=M6gn9Z4GPnXWBs5Ab/B2AmNWQ+mW5Wb5UmH/ZB/KCVm366MRoLq4MZUFX5nG6i7+K/
 UygDfMFw0Bb4tWrbjDRtrrstDHHtTvjYbJnWt3vLomc+G9nTctn0CISC8BC8anbAd8Ak
 walC+Z9yrepp2HFPT+LSd8XJC3JniB6rGBrUJmTxMjCSDFQCBz5RLgtzD2V6+MSMX8yy
 EKpXAX41jEDAb4dSQVhR8rT6pVWNIl0EDyW9+pZ/+I3JG4O3cvvlozzztQLCY/QEiTRN
 rOG3B6susWB2BRwlZ915AotDFDGl+8LSAubvbgC6fOSAzHHB9t+0PaBmzn/CeN69r1OJ
 sK3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797471464; x=1798076264;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aC9GlGEReCqCpK+244r0Bw4X8zT/d5F7QNTvEyv9kRk=;
 b=ASDkYXx0aAe/86iYwmCbIPSxfHwhiBHPMWVq56wjyDtzae5K6Bn0Il3hLCA9bCOQF2
 lnslq6HMfe7ygfljp7qvEoK8qg5pci3T3vEoFCV/nHkehVqTqvK4ATXDwIAc+fLCJ4ou
 BafbgxmeUPqKR3B9KVMNHD6v+0m5tPoFjOI9G787fqmCYnr1ry+qiaidWuYZnCqx3l9S
 9feeIiMxYJT8tVcZgr3erzsv6PVxGC+MntyC/sVcP9EkBIebn5DZQEcKH7A0s3g59L/n
 ppfvHmnHaoGeDkee3+il6vTMZ7HKXBwVOaf7kUciM6tg0pqyKKZPQdN51vYkPbRS4rVU
 KvZw==
X-Forwarded-Encrypted: i=1;
 AL+hErHBXIV4ktbzCJ7yAqFFKyRbDJHRrI+1SmrxrIJmRBOeZEsnxdgFG8bHv6B9g14/us1qvsQxtJwWUpaO@nongnu.org
X-Gm-Message-State: AB4q+uF852dIalePWgI4474DUATdIzCrpdmPHnTEqLCEyiwpLdH0fBAF
 bfwISAoNmn/QOGiyKTrWCZpHx4ibdhPHRgvXuKI6iYwVe/aP6g25PLlw
X-Gm-Gg: AZFdTZdNSDe1gB/h7xl+uRvf6SjEE8rYmtMCRpjNb79lZ0pch8Ia65gLsEWgBHP89x9
 coYsnYw+GJ9P/VJpcun1K+ARgAbHkgNRtNXV42gyqD/9lFj/5in3z+QGbDhu6YvgyjjH6HYovw8
 eJydIl0B2rlNUx5LoH/oVE0yIQV+6s5/fhQubkfV+1C9DbR9nkSSN0OGlGq5wh3FdUszWeIa6GT
 0z2SP5eknzWQnA2zEStwpDHfNJlAutgPRwfAJXMbbLtYsa9laaDOfqrI8G3oLPkh56UHb2mKrjp
 Z+sAEexL9ttI4b5XzBn77sB/HuYwbsHN/G43JFHSlQnMdkd1uBa+hQe29A856xQ8uE8c3NCnnwT
 eNcKylehNBM1ieEjgtr+dPKEbeP6NVpW9YYY3Hu2xi7hbp+eNEntSQ9wz6rwZj9hzSuPsdaf9yW
 a1eB+6cgRiJvy4gGaw1xRcBknI4U/qPPZ0gIrc7feyeQDZyOIW4MsaRaSdZU13Xmxe5a/WUpOf6
 qXmnzWH+M6S73urYT4nQbUKJp9+J62NM2pliMELt9gQnNw8/LYrZxow5eOme2TSWZGuFUF3Gvwn
 n3Fj5XUfF6WmK3q/TJRwo6oEkQT/Q3FdmuFDesytiZfhIesmER3tpWr3X9HXESCgL774nvzfzpG
 99X7X
X-Received: by 2002:a05:701a:cc88:20b0:1b6:2066:f506 with SMTP id
 a92af1059eb24-1bc09e44329mr195220c88.32.1797471464345; 
 Wed, 16 Dec 2026 17:37:44 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b783dc76c5sm13910047c88.0.2026.12.16.17.37.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 17:37:44 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Thu, 17 Dec 2026 10:40:49 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 04/13] hw/cxl: Check poison list command lengths +
 avoid pagination.
Message-ID: <ayM9oSRXgk724o62@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-5-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-5-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1236;
 envelope-from=anisa.su887@gmail.com; helo=mail-dl1-x1236.google.com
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

On Thu, Dec 03, 2026 at 02:01:14PM -0800, Jonathan Cameron wrote:
> Two aspects to this one but both concern poison lists that are longer than
> currently handled.  Firstly there is no support for 'more' in poison lists,
> so until that is added reduce the list length so what we have always fits
> in the in band mailbox.
> 
Maybe mention the original 256 limit was due to a miscalculation in how
many records could fit in the mailbox and this patch corrects that?
With the current wording, I thought the original 256 limit was defined
somewhere in the spec and the purpose of this patch is to limit to what fits in
the mailbox. Something like:

"Firstly, there is no support for "more" in poison lists, so the
returned list of records must fit in a single response. The 256 entry limit
was chosen for that reason, but miscalculates, allowing up to 4128B. Reduce
the limit to 32."

Also why 32? mailbox seems to allow up to 126

(2048 - 32) / 16?

> Secondly this is a variable input length command and necessary consistency
I don't think 'variable input length' is quite accurate? The spec has
Get, Inject, and Clear input fixed at 16, 8, and 72 bytes (r4.0 Table 8-320,
8-323, 8-324)

Instead this patch seems to be bounds-checking the DPA given by the
input.

> checks for sizing were missing or incorrect. The bottom bits are masked to
> 64bytes, so just change that test to not included the length of the poison
> entry (which is 64 bytes). Simplifies the test and avoids a bug due to
> wrong comparison.
> 
> Fixes: 9547754f40ee ("hw/cxl: QMP based poison injection support")
> Fixes: ff04b207a052 ("hw/cxl: Add poison injection via the mailbox.")
> Fixes: 6bda41a69bdc ("hw/cxl: Add clear poison mailbox command support.")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c  | 8 ++++++--
>  include/hw/cxl/cxl_device.h | 2 +-
>  2 files changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index 8bf4645762..9ec9d7e808 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -2984,6 +2984,7 @@ static CXLRetCode cmd_media_inject_poison(const struct cxl_cmd *cmd,
>                                            CXLCCI *cci)
>  {
>      CXLType3Dev *ct3d = CXL_TYPE3(cci->d);
> +    CXLDeviceState *cxl_dstate = &ct3d->cxl_dstate;
>      CXLPoisonList *poison_list = &ct3d->poison_list;
>      CXLPoison *ent;
>      struct inject_poison_pl {
> @@ -2993,6 +2994,10 @@ static CXLRetCode cmd_media_inject_poison(const struct cxl_cmd *cmd,
>      uint64_t dpa = ldq_le_p(&in->dpa);
>      CXLPoison *p;
>  
> +    if (dpa > cxl_dstate->static_mem_size + ct3d->dc.total_capacity) {
> +        return CXL_MBOX_INVALID_PA;
> +    }
> +
>      QLIST_FOREACH(ent, poison_list, node) {
>          if (dpa >= ent->start &&
>              dpa + CXL_CACHE_LINE_SIZE <= ent->start + ent->length) {
> @@ -3052,8 +3057,7 @@ static CXLRetCode cmd_media_clear_poison(const struct cxl_cmd *cmd,
>      struct clear_poison_pl *in = (void *)payload_in;
>  
>      dpa = ldq_le_p(&in->dpa);
> -    if (dpa + CXL_CACHE_LINE_SIZE > cxl_dstate->static_mem_size +
> -        ct3d->dc.total_capacity) {
> +    if (dpa > cxl_dstate->static_mem_size + ct3d->dc.total_capacity) {
>          return CXL_MBOX_INVALID_PA;
>      }
>  
> diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
> index d961f06993..3483148d4e 100644
> --- a/include/hw/cxl/cxl_device.h
> +++ b/include/hw/cxl/cxl_device.h
> @@ -478,7 +478,7 @@ typedef struct CXLPoison {
>  } CXLPoison;
>  
>  typedef QLIST_HEAD(, CXLPoison) CXLPoisonList;
> -#define CXL_POISON_LIST_LIMIT 256
> +#define CXL_POISON_LIST_LIMIT 32
>  
Could be useful to have QEMU_BUILD_BUG_ON check in
cmd_media_get_poison_list() to make things safer?

    /* No More flag support yet: the whole list must fit in one response */
    QEMU_BUILD_BUG_ON(sizeof(*out) +
                      CXL_POISON_LIST_LIMIT * sizeof(out->records[0]) >
                      CXL_MAILBOX_MAX_PAYLOAD_SIZE);

- Anisa
>  /* CXL memory maintenance operation */
>  /*
> -- 
> 2.43.0
> 

