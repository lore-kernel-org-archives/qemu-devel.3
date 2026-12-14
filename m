Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C54606A32D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SwGWXiqB;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EXPvrD30
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdDQI-0002Jv-3t; Mon, 14 Dec 2026 16:17:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdDQG-0002HS-6B
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:17:28 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdDQE-0007lr-6N
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:17:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797283044;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=FiNPyEpsKOYb5pRu5Ob3cDKgF1wSeOrWMvzEnTbb7GI=;
 b=SwGWXiqBLjaYWEHYKM2wvKQIknaTuZbfr9hG1Z+JKV0nWYn1wszqgYNlu5jVsDyoGEgAjL
 do/umKWBfXaLKnqJE149Q25Grwpfc69XdAauagYdlR6tmSUhOHEw4K2lVPxjZf4vilVS5a
 ge7hs6eIswCHrFOK8Hdd0fqSOB+UDL0=
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com
 [74.125.82.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-632-r9yhZ2wKMJaJwpZ8z7vcUw-1; Mon, 14 Dec 2026 21:17:00 +0000
X-MC-Unique: r9yhZ2wKMJaJwpZ8z7vcUw-1
X-Mimecast-MFC-AGG-ID: r9yhZ2wKMJaJwpZ8z7vcUw_1797283017
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b5fdc87a7eso54939c88.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 13:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797283017; x=1797887817; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FiNPyEpsKOYb5pRu5Ob3cDKgF1wSeOrWMvzEnTbb7GI=;
 b=EXPvrD30sEvLwlqmAfDui0a2PzHZKKL2RRkJzVKHe9YS+4yHKYfTfGN+eEDlTxKNzn
 kZvjyXUL2nPgCyowzhq6JY3IauV5zYpL7hsefRpMQ2brsn2iuq/WAPeagWwFWB2F/GnV
 fItyjcGkAQrkeRwks2VFL5AVmBf1yQuWRcCVyk8i8ihAgSqfaVMdmDkRxaImc4Ilx00Q
 n5Lx56ja7YQPVAjc0tdbfwW39VsKbj6evjO5RVyzdca35YEeUw3wCfut8oQ84FjAZBAw
 hWcm1OOSxWcdEKGktdbqOfIRa0qzK89pRKgdPiX2l0gpvW7SxyowTQuRtMvfLNzoRkSP
 EZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797283017; x=1797887817;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FiNPyEpsKOYb5pRu5Ob3cDKgF1wSeOrWMvzEnTbb7GI=;
 b=aInmklLWN2j28QOEdwEqDxk/4s7v2eOtrU47xktH6KCmav3cxIIgnXwmZEPMie3eu8
 Lq49+BipXztOEOwJ4/5EQ+rFhEBjElU761Syoy7cFAuX+8TgLtpNapRrpe1Xk5uzWwbr
 DnXxhWm5rSS79IV/LmFmkPMuxpg6TgIYpfRto0fhCLceG6qNi896R9F2WHOwX0j7lTMp
 udMn1N5ayk1nWTgqfZAMHhh+mAwO1KEAt0oQtcphmQ3ls3DJjbmGqoShv/dFaoy1HchJ
 8cSbW1KksVqFD3zbhXLm0fwM664dJ05OqOkd84xxf9TEQYmgvRIhvAlollFr02+uLIoB
 AhDw==
X-Gm-Message-State: APuU4Z+nyMSpa5ZIW6JiH1Gh+FE02b4QYfI0wOLzrPOIX/XkOGUFzQuS
 LaFiMOqTCDanGcbSzImbUXY04djfOwV9zKby47N62uE0026xMrixWz5hMB62RPSFLtUSLjN54mo
 AOnecoiATienyRYDCK0GnOaAfNGmf3jZ+Tud2iRNIznYkTPHTVfusbh2y
X-Gm-Gg: AZFdTZcLGDMZCoSEWz5Gg2x/PA7LI42iMSQZA53cTCSar8O17yLg0EFFiOFeRQHsqAl
 KCli/9USrorUdw9cpAdt6bREpbxO9GeWdHfOtR781NZxy1RxGgDuxoluLTAdv6LgbeZMvdC1EbE
 bZAdBEFuJV0XegQbOmN15TcUMkHGqRtu7sx11VW+0lIizhX1OKVhF5uyWAJZWtx9/r2l6XT5QXd
 EAakrMjUZNepJI+UsgQGuqYv5O1ngmbQRNDSkZYYRRjCA0CIhcEGZgvE9v9WyrMdswOSEl6LMhL
 23OkhqEw1XN+ctby3ESJb8JldZECenXqmCW5quikE7Zck/nZfgYpXvELrmjmJgkiDrKJ6WnmsTn
 jPA8NAR/BM8rDZQsQ4O10dZEP5RcT7/nneflIyZQoh4Ie
X-Received: by 2002:a05:7022:286:10b0:1b5:4401:9d69 with SMTP id
 a92af1059eb24-1b6252bb8famr5028157c88.25.1797283016648; 
 Mon, 14 Dec 2026 13:16:56 -0800 (PST)
X-Received: by 2002:a05:7022:286:10b0:1b5:4401:9d69 with SMTP id
 a92af1059eb24-1b6252bb8famr5028136c88.25.1797283016121; 
 Mon, 14 Dec 2026 13:16:56 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b6221374e9sm26603866c88.8.2026.12.14.13.16.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 13:16:55 -0800 (PST)
Date: Mon, 14 Dec 2026 16:16:53 -0500
From: Peter Xu <peterx@redhat.com>
To: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org,
 =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>,
 qemu-ppc@nongnu.org, qemu-arm@nongnu.org, Fabiano Rosas <farosas@suse.de>
Subject: Re: [PATCH] migration: Ensure VMStateField compound literals are const
Message-ID: <ayBcxXxBxrZv2mF2@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261120172902.63398-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261120172902.63398-1-philmd@oss.qualcomm.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 06:29:02PM +0100, Philippe Mathieu-Daudé wrote:
> diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
> index e7514a4a9f51..d7503357c861 100755
> --- a/scripts/checkpatch.pl
> +++ b/scripts/checkpatch.pl
> @@ -3409,6 +3409,12 @@ sub process {
>  				$herecurr);
>  		}

Just noticed this doesn't apply anymore, needs a repost.

>  
> +# check for non-const VMStateField[] compound literals in .fields initializers
> +		if ($line =~ /\bfields\s*=\s*\((?!const\b)VMStateField\[\]\)/) {

                                               ^
                                               could add \s*?

> +			ERROR("VMStateField[] compound literal should be const\n" .
> +				$herecurr);
> +		}
> +
>  # format strings checks
>  		my $string;
>  		while ($line =~ /(?:^|")([X\t]*)(?:"|$)/g) {
> -- 
> 2.55.0
> 

-- 
Peter Xu

