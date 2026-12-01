Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94A5606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCoNDl6/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWYN-0001yh-FM; Tue, 01 Dec 2026 17:42:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xYWYI-0001vF-5L
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:42:23 -0500
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xYWYF-0006gF-KB
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:42:21 -0500
Received: by mail-dl1-x1234.google.com with SMTP id
 a92af1059eb24-1b5bbedcdbeso2210001c88.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796164937; x=1796769737; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xSlHA7/DmSXqehcBffrMPCHWsxmyK69H64BYh7R0yFY=;
 b=BCoNDl6/my+t6RqG2V/BT/qkp3x9XGNJRBCSvG3kjjYL9dGSkcJ5dLFUwAfinojCiw
 BtzgBTHmGRh5UUCAvlbENzjcxaae6GyplsX55cu0yk+ACwmpEhL0F6om/WIbJoFJLK+3
 0F4ipFm38OAK4rOWMBUigqiLxIDhcEa2us+u2d2Wx/Z99Rc8E8sUcqEg4sEjIV4N4lR+
 l4RlaMYhgRwlmutmFAGLIGB1SqfgXEyNF5ERcidiPkTX3giC+hzqBSKrCcADDKkzxtq6
 6jGVX7r/FSvNjD/AYcWUIJbBw2qXumK9LH4XEH8iig3ssRrv6yVzcxf2d5OB+iwIS5Ai
 KgGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164937; x=1796769737;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xSlHA7/DmSXqehcBffrMPCHWsxmyK69H64BYh7R0yFY=;
 b=ID5bGVfaOXTNK61f/O6CpYlI4NKRPaV9sCmY/SVlN8/BRmu8c0mycAe9ks1eek4Kjz
 iHacDHFJUpItr+OeGtD6wlw2wshtFGKywTH1VB9oH0qJm9JlLGIQugSIOY1fCTnyeDmM
 mxaAVMJuTrXXx+S/2y1gQjTP6kcROQHofx3BPEBtNxJNmpK1AtVhZCWRnIhuPxZuW1zy
 0A06ynTdYivaWSDJdpEAG5rRxOKioDwLlwbggHf/adlQV+BA1Z4NToMK43BWmLmbWGJV
 VhlwlHveLpt7Xxzc/2JJlObd+Vj4voR15SiA27HDuCsywCtQB/+JJ/rE9+qZvYsUAbYi
 MzGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFIlvqA2DThbdXepNpdpZpHez3Oi32EGZ62yHkyWXPAZ6oTXGo+4zcjxT6jkInlw9QLfkCo8kGTgWrI@nongnu.org
X-Gm-Message-State: APuU4Z+MJLD7udl2yqV9InhgUCjQoQnnVtr2jb4gYWSNzhX3DrF8ZwfS
 2QbKzYBAhJteVz/hpGpuCxfg/oCS5nC1B1AAAu0CwAoSsKb+vu5/blb4
X-Gm-Gg: AZFdTZeoqGyxy/jtOaoF/l0boMxP7wI3gFLjSXdzb20XHfVpGJxEAyU8i2hqS1y3mjV
 ucB2BzsDCqdp/XYYWzEtjbiuVmlHCccZFr8a8c0hUJSDD1b+vIArdmQEQWChNSzGcphfoKMEGz1
 YGNOWb9k+ZqbLBNElg6MedEMlopgZSCdWtuslHNzaIwFWxcr1p/SbsnH1FSqs/gmI1QqxOMkPqc
 tDCurnpA4gQuvaMGEeVk1uqKnhiIDLz0QXTsRP6CMkBgKR3qFzSFFQmX7FpNTR1cQGtJrptyGvx
 yeLNMeZYFLd1upNMsVkG6X9emLVkPDSKPkzksNqSagiIanKaQGR8sV5assg7MrCU3ZkR3Yfd/V9
 SstGiFkOvhvSVrZyvNO8fSnqk7SQrirZgsmjBSyFbYt7g01ElPdvOJgXrp1xaE6+LieZeY1Y85+
 6k14RZTMhicgGe9BMnGNQehm/GkTq+Wkm1g9ltYihPDvnzPcwH01SpZEIaHnnjc6vCLJoS+XYOF
 ft4st2TR5fiKlFiLsSlwJMqfZoIbglhktaJ+Jj4SPMyx/V5wbTwpeX9gJOVnncXYcUtFORyfjNY
 mQy3XkQj3U9thTHd+YMES6k00Q==
X-Received: by 2002:a05:7022:1187:b0:1b5:31e4:9970 with SMTP id
 a92af1059eb24-1b55689ee2dmr38169790c88.8.1796164936940; 
 Tue, 01 Dec 2026 14:42:16 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55ff0e4e6sm80182261c88.11.2026.12.01.14.42.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 14:42:16 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Wed, 2 Dec 2026 07:44:13 +0900
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: mst@redhat.com, jic23@kernel.org, junjie.cao@linux.dev,
 qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 2/4] hw/cxl: Fix CEL command effect bit positions
Message-ID: <aw9NvUlRNIfs21rM@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
 <20261130154517.3480390-3-dave@stgolabs.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130154517.3480390-3-dave@stgolabs.net>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1234;
 envelope-from=anisa.su887@gmail.com; helo=mail-dl1-x1234.google.com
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

On Mon, Nov 30, 2026 at 07:45:15AM -0800, Davidlohr Bueso wrote:
> The command effects from bit 7 onwards are off by one, and one of them
> is there twice. Per CXL r4.0 Table 8-254 (CEL Entry Structure), bit 7
> is Secondary Mailbox Supported, bit 8 Request Abort Background
> Operation Supported, bit 9 CEL[11:10] Valid, and bits 10 and 11 the
> configuration changes after a Conventional and after a CXL Reset.
> 
> As a result every abortable background command advertised Secondary
> Mailbox Supported instead, so software could not find out that Request
> Abort Background Operation applies to it, and the FM DCD commands set
> the reserved bit 12.
> 
> Fixes: 98cbac128f1c ("hw/cxl: Support aborting background commands")
> Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>

Thanks for fixing.
Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  include/hw/cxl/cxl_mailbox.h | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/include/hw/cxl/cxl_mailbox.h b/include/hw/cxl/cxl_mailbox.h
> index a05d7cb5b7d1..752758219792 100644
> --- a/include/hw/cxl/cxl_mailbox.h
> +++ b/include/hw/cxl/cxl_mailbox.h
> @@ -15,11 +15,10 @@
>  #define CXL_MBOX_IMMEDIATE_LOG_CHANGE (1 << 4)
>  #define CXL_MBOX_SECURITY_STATE_CHANGE (1 << 5)
>  #define CXL_MBOX_BACKGROUND_OPERATION (1 << 6)
> -#define CXL_MBOX_BACKGROUND_OPERATION_ABORT (1 << 7)
> -#define CXL_MBOX_SECONDARY_MBOX_SUPPORTED (1 << 8)
> -#define CXL_MBOX_REQUEST_ABORT_BACKGROUND_OP_SUPPORTED (1 << 9)
> -#define CXL_MBOX_CEL_10_TO_11_VALID (1 << 10)
> -#define CXL_MBOX_CONFIG_CHANGE_CONV_RESET (1 << 11)
> -#define CXL_MBOX_CONFIG_CHANGE_CXL_RESET (1 << 12)
> +#define CXL_MBOX_SECONDARY_MBOX_SUPPORTED (1 << 7)
> +#define CXL_MBOX_BACKGROUND_OPERATION_ABORT (1 << 8)
> +#define CXL_MBOX_CEL_10_TO_11_VALID (1 << 9)
> +#define CXL_MBOX_CONFIG_CHANGE_CONV_RESET (1 << 10)
> +#define CXL_MBOX_CONFIG_CHANGE_CXL_RESET (1 << 11)
>  
>  #endif
> -- 
> 2.39.5
> 

