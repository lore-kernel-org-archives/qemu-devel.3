Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31313606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Re138srR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYs7C-0001zH-EK; Wed, 02 Dec 2026 16:43:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xYs7A-0001yl-Dp
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:43:48 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xYs78-0004xS-MR
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:43:48 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-386d1859e1cso271341eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796247825; x=1796852625; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NE50f6QG2D5f0q81T230b1z2+tRy/4P6BWc3/8XupLY=;
 b=Re138srR/YuQpVHmsBonhBUHE5dysW3YS5378ldFdnM94xpJRLBZbruzN/m6GkdgVD
 tpTr1xYiUtZSjr/J382dKO+WdjV0/Gl0BpzeWyYTXVXRUmuPhMqnuom4MAAnHCrZm+EW
 HwLuZZ+LuFoN8XxQfAi2K4bU7DN+HpMccqtKTjnWLLdaag7ePy64N862qVJaXly66GSS
 +N+TFV6257G7x1jb+OUdLFd2soc6eys+pKlWvyQxSh436frl7BVKac0KnBVPpPHeeY+x
 7l1T0Pjm7XCZoPqEt57JMWgRIqxdVeWY899yUMK41vnjHavaD0bXh/1IMJFLYTUqe9s1
 lFqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247825; x=1796852625;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NE50f6QG2D5f0q81T230b1z2+tRy/4P6BWc3/8XupLY=;
 b=jFxxTy5Mp1C8kTnSPFs6zuM24t+/rT0Tq1f1hzPwF4bs81LwvXwMqSild9LNMzm4sH
 MsQygb8zGCCfSg2Oj4sNPYTltBkVC+Gki1MeNXM069q0cNjlQNDEBxZTHKdot0P9Dsd9
 ZgBvkttvWP5793GFxoiayPGGZdQsoYoE3SS2yf6eQsK8r/YWxKQzbTT0dQpRbc80XT9r
 oPdvVnltrm92xIh1npthr902ZLS50c9vQHsFiWOR3h5cZonGMp8GkFJf5brCEGvrIzV4
 FdX4C99J22T3myyIrPVOH6wpYbWn7EKRxJOuyh/OTffki4Eid0IZqIs2z7KyPNaVHN0+
 5NCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEZv5VbsdfIY/UUFrkmEY2nPtOnZGEHNgozxLzWIbbas2TAaSfA2AjjHCJSQImIzxw5w3pH2kzd2kxA@nongnu.org
X-Gm-Message-State: APuU4Z+QdFkl3tHr2Ftk/klIT1fEe1b7bPB+gozYwU7I71GSMIUxeWrX
 RQB8KyvzXVe5rqgQUi2Fid/CE+Cq5XZ71Bp1OmZmdo8ioAPl8b7/v9v4
X-Gm-Gg: AZFdTZcksc4mf3XcLSQcO6e7zVeguobcwhjoUlVoYMPzxetW+5VKmSDSmCb78FYigdn
 KzihqhUDjuYrh8XE2UkhvRAn3KJNvlT221WtzZZi1UR14BTAUQcwOc9wmOkZmeTYjayXir8DVBQ
 RqVXZbb4Pa6Z6OZfCfzHSpwCZ2e3mLi/7pGpDlNG23cUa5gFddc5wTRcnF2WxAiD7WIVHtgvDmv
 PqKm37E8M+BazDkwmBtQTHKAb6XfdyShxE+DAxLdXITiy+25PZei3ZVMQq42ilTGwzjIvuPJZzO
 1vQlIwzRg01BrJhqJtl59OO+392hezuEvh9ZFNS7GjBY07thHYOagijXc33df5E4PnhanSH+PsG
 8UB3S2SVuaqaQVCwoNU89vjHl9J40wUbUs4C8wMMreHYQbfrHp/4cOqxFHI3ycrK5xXXZ2kSMpH
 ahQKn/IrlWQyf9fbmAZpRO6AxnoJ1XM9N6nuan8ZgrkQOMQgWPtrtPt3Iux6WvT7TjZW5N9Ps59
 wp/pcJr6fqsVLDWlluBBoR9dr7GAVHFop0G6/fQAIQ4F/5pfdIM7sd+6MTUtf/ojVwHK18NLYMo
 117tiyl/Q810Od5PskgAc+iTwA==
X-Received: by 2002:a05:7301:1526:b0:36a:79cd:12df with SMTP id
 5a478bee46e88-38742bee19emr91085eec.9.1796247824634; 
 Wed, 02 Dec 2026 13:43:44 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385677c0c1dsm135912221eec.21.2026.12.02.13.43.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:43:44 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Thu, 3 Dec 2026 06:45:39 +0900
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: mst@redhat.com, jic23@kernel.org, junjie.cao@linux.dev,
 qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 4/4] hw/cxl: Fix out of bounds read of the CEL in Get Log
Message-ID: <axCRgxV6Mc1Zuxop@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
 <20261130154517.3480390-5-dave@stgolabs.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130154517.3480390-5-dave@stgolabs.net>
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=anisa.su887@gmail.com; helo=mail-dy1-x132c.google.com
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

On Mon, Nov 30, 2026 at 07:45:17AM -0800, Davidlohr Bueso wrote:
> Get Log treats the Offset of a Command Effects Log request as a number
> of entries, not of bytes: it is added to a pointer to the four byte
> entries. It is then checked, as bytes, against the size of the whole
> cel_log array, when the log is only as large as the entries built for
> the CCI, which is what Get Supported Logs reports.
> 
I was somewhat thrown off by "It is then checked, as bytes..." since
that check comes before the offset calculation. If there is a v2, the 2 issues
can be distinguished more clearly:

Two issues in Get Log currently return the wrong entries and permit out of
bounds reads.

First, CXL r4.0 Section 8.2.10.5.2 requires returning invalid input "if
the offset or length fields attempt to access beyond the size of the log
as reported by Get Supported Logs". Currently, the check compares offset +
length against the whole cel_log array instead of the log actually built for
this CCI, which permits reads past the end of the log.

Second, the log is copied incorrectly to the return payload. Offset is a
byte count, but gets added to cci->cel_log, a pointer to four
byte entries without a cast to uint8_t*, resulting in the offset being treated
as a number of entries. This returns the wrong data for any offset but zero
and the guest can read up to four times the cel_log array.

Check the actual size of the log and calculate the offset in bytes.

> So a read at any Offset but zero returns the wrong data, one beyond the
> log succeeds when the spec asks for Invalid Input, and the guest can
> read up to four times the size of the array, most of it past its end.
> 
> Use the Offset in bytes, and check it against the size of the log.
> 
> Fixes: 056172691bbf ("hw/cxl/device: Add log commands (8.2.9.4) + CEL")
> Fixes: a3de73c2a835 ("hw/cxl: Avoid accesses beyond the end of cel_log.")
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>

Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index 5d225ff4dd28..f2dfdb9ca4eb 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -1206,18 +1206,19 @@ static CXLRetCode cmd_logs_get_log(const struct cxl_cmd *cmd,
>       *   fields attempt to access beyond the size of the log as reported by Get
>       *   Supported Log.
>       *
> -     * Only valid for there to be one entry per opcode, but the length + offset
> -     * may still be greater than that if the inputs are not valid and so access
> -     * beyond the end of cci->cel_log.
> +     * The log is as large as the entries built for this CCI, which is what
> +     * Get Supported Logs reports, not the cel_log array that holds them.
>       */
> -    if ((uint64_t)get_log->offset + get_log->length >= sizeof(cci->cel_log)) {
> +    if ((uint64_t)get_log->offset + get_log->length >
> +        sizeof(cci->cel_log[0]) * cci->cel_size) {
>          return CXL_MBOX_INVALID_INPUT;
>      }
>  
>      /* Store off everything to local variables so we can wipe out the payload */
>      *len_out = get_log->length;
>  
> -    memmove(payload_out, cci->cel_log + get_log->offset, get_log->length);
> +    memmove(payload_out, (uint8_t *)cci->cel_log + get_log->offset,
> +            get_log->length);
>  
>      return CXL_MBOX_SUCCESS;
>  }
> -- 
> 2.39.5
> 

