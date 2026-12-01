Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB5D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 23:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stdpzHLt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYXCL-0002Cp-Nq; Tue, 01 Dec 2026 18:23:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xYXC1-00022s-GJ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 18:23:32 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xYXBz-0005AO-4d
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 18:23:24 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso7503580eec.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 15:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796167401; x=1796772201; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vNHfWSic28m+MIjduYr0wGz2/qgt10BI8kGTPVw6pF8=;
 b=stdpzHLt5AdZsQrrJWVuiBomcnf/ALh02/ox0yKgsdUWAHlgPEnBtr03886qgTpOZi
 Tyv3ln0bOp5fozlrjzlVEfu+N87a9wcwNNrsxfOGUgQRrqmLooUdLdUBEqw9gmBLjXIb
 fB68gvSNScn4xuNOnqCBkAWtdrqxT5rUVt4mFBDw2ZR5/nRXqlVO70YjRnMJRcAfLf6k
 HV7vctIGfG5kpBIxe762f7fxnm1q+UNSxHdDOVj+QoFg+5gaO9n6kqU1M2bE0vGLDPM9
 Meao6YaKoR1FTjmthJGhOX/QW2Ub2HHmwL52zxTyRltc+V/9K2PAr+6i4Zd9/NUWy1pq
 O1Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796167401; x=1796772201;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vNHfWSic28m+MIjduYr0wGz2/qgt10BI8kGTPVw6pF8=;
 b=T0/6tKUsJbqZmqktDeyd8dPC8kRwmL3Lhb7NN5dMgiab0JOgH8H3XXuuUOG6KFQVkf
 KkqyaMLHXk37Ti2OTo6EX42LGv9miYDwmKGi8Nz/ci47NF5VtRPMwGCaN4+vLtgdOc8p
 Y1tspdWQgciX3j/bCgnumd7EjJOdxDaFWAOTzG1eM/Z1n7GPbldVAMmjIn5n8YE5u4C1
 a3wQ5jAD84lDsVx/XPkccd9dm9rh4zhBfxF2vkna1dCvpRpuOY10qDulvuLBNoUVw54A
 CJs62bqvRuHAj+9B6qVWJx0nh6WdEhUDObGawBYHx2MvTNW75Hj4GBdFzKh6IKroPiYM
 OB4g==
X-Forwarded-Encrypted: i=1;
 AL+hErEzU+sd30Ov6g1GR6Hkmpu24T5zpmwjFKxwNqmQpjuKh3Arr58raqvMhoHMgDCI5FKvKqO2GkLHL8FJ@nongnu.org
X-Gm-Message-State: APuU4Z9mdBJtAwQPDdEER2PayZlvq1+OoCulvGqcWZK8eRbonZdlQekD
 OEWNscEJXDMOhhVWzKne38Ij74M8piAw161w2RNk+21Pok/+9/Aucc+w
X-Gm-Gg: AZFdTZdvOBX+ix59T1KhKaY8L1WaFJb5m3teQINuYK3Z+pxuxQ2XHl3s3bkgjgsuS7Q
 2lNl4TFmhyXdNfzoy2xXcxZ69X5UWe1HjKwSHO8R84gYPijq0LYOVoPEQlril1OqA+HH82LSCyp
 hZpu35XsNS1X+NR2AziZCI8NbXiN47ioUrfF16BoEtYce6WiV9naKlKm0nQ51H36X4fLdlTUsCf
 XJMwS9FggNBDDRmIBDLF2lKekT8oOslVVM71DmQvrvDeUkHJFSqa/8cbMx5TfNjNf3ueHBjOcHQ
 5ZW2hQLNUNjvEIsxzu00fcvqAy0tUonwIsDNCL7lQ23uNULIs2LAXX6cGfkKp/GYk3aBxocf+6L
 8DZNrGAVgao5EblZMWmF4EaFRTcXk2XfOVAfMztOlIVNSYgWh7lA3sYl2b5Njb2u0FtZIlSO9wq
 sRyvXZOPP09n4DN3TODUkqPWjMtcT/lMa4Wxh5OgapfEyPPqvWN8+4/CAzlVsxDTsbDk6BysGa4
 urIkdbxhWE99jzLbxFeDZ+hmt650b4G7reMR11xUAAMSKRpz9wc+6AxdYIGmK0Vwx/S5aifQ5fg
 4KT/U6heDekcIK4ZEBnq7oB8Cg==
X-Received: by 2002:a05:7300:c3aa:b0:385:c28b:a4d5 with SMTP id
 5a478bee46e88-385c28baffbmr39066041eec.17.1796167400705; 
 Tue, 01 Dec 2026 15:23:20 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd40c5sm138344159eec.10.2026.12.01.15.23.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 15:23:20 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Wed, 2 Dec 2026 08:25:17 +0900
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: mst@redhat.com, jic23@kernel.org, junjie.cao@linux.dev,
 qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 3/4] hw/cxl: Set CEL[11:10] Valid for the FM DCD commands
Message-ID: <aw9XXfR26uLdgQ4h@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
 <20261130154517.3480390-4-dave@stgolabs.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130154517.3480390-4-dave@stgolabs.net>
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=anisa.su887@gmail.com; helo=mail-dy1-x132b.google.com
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

On Mon, Nov 30, 2026 at 07:45:16AM -0800, Davidlohr Bueso wrote:
> Set DC Region Configuration, Initiate Dynamic Capacity Add and Initiate
> Dynamic Capacity Release report a configuration change after a
> Conventional and after a CXL Reset, bits 10 and 11 of their command
> effects. Per CXL r4.0 Table 8-254 (CEL Entry Structure) those two bits
> are only valid when bit 9, CEL[11:10] Valid, is set as well.
> 
> Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
> Fixes: 42cbc937d4f6 ("hw/cxl: mailbox-utils: 0x5604 - FMAPI Initiate DC Add")
> Fixes: fdd48ce20ce1 ("hw/cxl: mailbox-utils: 0x5605 - FMAPI Initiate DC Release")
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>

Thanks for fixing.
Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index cbd6ebf9fea2..5d225ff4dd28 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -4571,6 +4571,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
>      [FMAPI_DCD_MGMT][SET_DC_REGION_CONFIG] = { "SET_DC_REGION_CONFIG",
>          cmd_fm_set_dc_region_config, 16,
>          (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
> +         CXL_MBOX_CEL_10_TO_11_VALID |
>           CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
>           CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
>           CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
> @@ -4580,6 +4581,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
>      [FMAPI_DCD_MGMT][INITIATE_DC_ADD] = { "INIT_DC_ADD",
>          cmd_fm_initiate_dc_add, ~0,
>          (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
> +        CXL_MBOX_CEL_10_TO_11_VALID |
>          CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
>          CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
>          CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
> @@ -4587,6 +4589,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
>      [FMAPI_DCD_MGMT][INITIATE_DC_RELEASE] = { "INIT_DC_RELEASE",
>          cmd_fm_initiate_dc_release, ~0,
>          (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
> +         CXL_MBOX_CEL_10_TO_11_VALID |
>           CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
>           CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
>           CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
> -- 
> 2.39.5
> 

