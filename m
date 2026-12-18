Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE164606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 00:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zteF6zqI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeLOR-0005vp-Va; Thu, 17 Dec 2026 19:00:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xeLOP-0005vb-Tx
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 19:00:13 -0500
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xeLOO-0002pN-6e
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 19:00:13 -0500
Received: by mail-dl1-x1229.google.com with SMTP id
 a92af1059eb24-1b589050416so1865872c88.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 16:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797552010; x=1798156810; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lJgqbCy++wcBl/JeXhbguu3sJo66bphIuuCO0aKm3DE=;
 b=zteF6zqI5DtRHt0VlCnMIjjJ7eqnbBcOuiNr6rMCJ5LnQrppDrzKY6JxBjQA0l+eod
 vfhpVeJkgb0x6H7SpphJUTYwdCjydfvg+NnDV8+Nlfgu6CjemXsPsw0e7jcmbo04Nnta
 r6DvYTm3lEh9IhMrcoYXgDV3TNNNUIxt9zHa2Cwv0qQIm7hUjbEbb1rPKK71YIBrwl91
 ZbZ7KiiZ0UiAVSkk0shI1W0wsNPh4u9ZrIHITk6Bw43OL8rJOYL1kJ/veSa4PcEF+bAG
 5QKdjKiro1v83s0JTRSAYkhP46v1Tg6MS2Cg2/RjXV+dWGadoleHkxXvZWuSzzwWBc5G
 KryQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797552010; x=1798156810;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lJgqbCy++wcBl/JeXhbguu3sJo66bphIuuCO0aKm3DE=;
 b=XCel3p55If6L+FLXVwk5a5n4Ap1mRFL2Ja4pZbPlvxwNL21qOgWuKdq++U7YLI5Ucy
 HciCiserXphblFzQl8xmG+zXJBbtqioGelCO6RUg1dGfKgvVWMfoNDsWOB3394M2Ncss
 KDS3IGPNHcE21OwREEEKdgeAoc96bU5aAW9wvaKxo64pA8idJVrV1Qz6gILIFiEM1tDi
 aVUJsn+VVYyc/Cw76cJEFn0zf8VSayBnqcWQkDpY9E5a/i279NUvXUFtL5GgUgP7LjGc
 DxwONZTsGNWyAx2vfYWTH68UZN4L7OPiKClfqAOLYeOsbOT9NBvHhtIwKtAZIOGwgREA
 CtWA==
X-Forwarded-Encrypted: i=1;
 AL+hErG4Y3rmQsieIRgW+EpPUsNe0HP1tCkE5GeRO/CJ05cQMONnxqQiQ6IFYJHbpbDK04WdPNW4dAKXRWW+@nongnu.org
X-Gm-Message-State: AB4q+uGksmFWjhiCEzcLBxY2k/7XdzTC1szDHeQ/eCW5XJs9HiLIG3NF
 jgHeErqwJaw3IPWeXjW+5oSpEaOtn4TOz6e0D93QUraMUfge9r+ar92B
X-Gm-Gg: AZFdTZcT4xqYVjvGxjB7enfSRnB2GcZ2iJkwlFUC9WP2yV399aVweYLhfyJ910BhQjl
 /bZpIWzzw7iuADZ0+01gdJ6DZ1aAW35fCE8w7GN2kbfCz/LqDyXh4mkPriBOhL3olnZ8G850N70
 ZqhGbsEetBaQf9ItUJxqwQd3nJa8mKrXihftSRLPTYiYwM2UEDbhLWajDhXC6T+h7Oe6VicdKgo
 yJ7sLUjPuX8/HLgs4P4ScmBC/wAQf41wd8yjh7NO+6FInMXzvehXhA4MwT760ReXILMoOWRWtlC
 F6pV4dfyrWWyz7v2TbgeQSj3i2syuz6DSBa3yirKnFRQ8n0G0jZat8Tonk6jdTR2Mu5GGb0k0Ej
 F7V4L80OQFmGPbWdUnxYQVUnhhUQuPdpHFxYOlp3RbPiI/dQmkuTfr2zofmpekOTZn7u2G8/W8+
 4KjNI2S3D5tbDcMJitegjyCqbDvaRqyYxPu8Co6R8giU6abaXp6gCQFMU2EazFqQzhK5aP18HBh
 sVwxFno8lVr5d+dAllCctg8ERzAIjF6nuRdQRldxsGAQtW2iwQA2Z2UEiMUAdeNVqPxs9lczcvq
 ZwuJPJ/TPkm2nJl58U5v56p007ni8c+Q7rI9udt2Nj4LmUDcskpl62cTUnYY3J6p7yfUelN6BEI
 yaea4
X-Received: by 2002:a05:701a:6946:20b0:1b7:ef66:feca with SMTP id
 a92af1059eb24-1bc09e42396mr3057418c88.7.1797552009607; 
 Thu, 17 Dec 2026 16:00:09 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78418aec6sm21517609c88.4.2026.12.17.16.00.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 16:00:09 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 18 Dec 2026 09:03:13 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 05/13] hw/cxl: Fix wrong error code for out of order
 event clear.
Message-ID: <ayR4QUSA-iMJiNLG@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-6-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-6-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1229;
 envelope-from=anisa.su887@gmail.com; helo=mail-dl1-x1229.google.com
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

On Thu, Dec 03, 2026 at 02:01:15PM -0800, Jonathan Cameron wrote:
> Minor issue of wrong error code returned.
> 
> Fixes: 22d7e3be0714 ("hw/cxl/events: Wire up get/clear event mailbox commands")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Anisa Su <anisa.su@samsung.com>

Found something else that might be worth fixing along with or in a
separate patch
> ---
>  hw/cxl/cxl-events.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/cxl/cxl-events.c b/hw/cxl/cxl-events.c
> index 5356dfb5b3..9302d55321 100644
> --- a/hw/cxl/cxl-events.c
> +++ b/hw/cxl/cxl-events.c
> @@ -223,7 +223,7 @@ CXLRetCode cxl_event_clear_records(CXLDeviceState *cxlds,
> 
In the for loop right above ur change:
    entry = cxl_event_get_head(log);
    for (nr = 0; entry && nr < pl->nr_recs; nr++) {

Do we need to return CXL_MBOX_INVALID_HANDLE if pl->nr_recs exceeds the
number of entries in the log? Currently the loop ends when we reach the
end of the log, clears it, then returns CXL_MBOX_SUCCESS even if extra handles
were passed in.

Thanks,
Anisa
>          /* NOTE: Both handles are little endian. */
>          if (handle == 0 || entry->data.hdr.handle != handle) {
> -            return CXL_MBOX_INVALID_INPUT;
> +            return CXL_MBOX_INVALID_HANDLE;
>          }
>          entry = cxl_event_get_next(entry);
>      }
> -- 
> 2.43.0
> 

