Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B34606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=D/YxMLB+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWTd-0006kz-QY; Fri, 18 Dec 2026 06:50:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWTa-0006hJ-Dm
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:50:18 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWTY-0007Gp-Px
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:50:18 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-680b2ca9f8dso1704067d50.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:50:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797594615; cv=none;
 d=google.com; s=arc-20260327;
 b=f8HZcMo/bbcyi2T6HrthFRAv1uwCeWLDAt2q7W9f1456RzeLLirjm/uAGEFuov1YAf
 6Pu2p9P3uugeQdpQ7C/X5nIex2cEIUuNClheljAuGJc3pDEwhwSC11YVrTxvKkOLL82O
 cAkPH205D3o3rTJkWpaaFN5X+oRX35yGugm6DuL9idqisGA+seBkws8A+1jNG6FUHSsB
 x5ol+PPcbjfOgZbKzQmW7YWkBpzESMsedZ7QeYt+EMiywOdkoJUhm9R50oFfrNzBP2Iu
 47ejk6T78Nm/t7yM4+vCLHE10DTUEsAjO84g5Lcywx4SGzNUrr4WJ5gYbABIZFgvIisU
 XScg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=HV9JXyKC4Vu/3MtBbvq/ZUcx6m+i2Ln0q6GZ54bjU68=;
 fh=Qpl77bHkcE0bYSjiKXT9vs9obKUyn+uhBwvH7ERnfRM=;
 b=Fdzb1s00U1PMGzPyb7AZ6zvwXXC3+3cWJiGMu5E4MtP/itrCS/iCv3GzNCt4Jwa7eH
 ld9YH1gy0L3H3QKW0vYJuLegIzGTYkRLwNhNmPrrnUetimy6fuhq6TAVrH2Ecw1QKOT1
 zozeIUqlgV0zN1bla748J30IZPm+FDvLUmCQahxaV9IGTZD1573hOIKih9v1PlAIpFQ3
 24nfuube1amdBj/cw72DVJcDioEtC9d5WHDLEbvyn+PDb5jiRw1c6VFvZdyrLpvvMt5i
 /jzKRjCzgT+mjO0dJYFjvElkR0Jj+vQCyXqbE6FgiuM1oN6hchXGuIe3SPfRxvBEmlE9
 FSjQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797594615; x=1798199415; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HV9JXyKC4Vu/3MtBbvq/ZUcx6m+i2Ln0q6GZ54bjU68=;
 b=D/YxMLB+acB+UkLo4Cam6GWdzDxmwf9CMEjI8dHLXPRX+9QdFH++aRZ0E/HApRPDaH
 0uO38dGRyuldbZpp/q0kzVPm9NOWo+xga1F2F+TJvJf8MT3K/swGIFpTmX6viAfPYRPp
 GrkyTTmkrq4oeVRkdHbtsobTIxvXD3M17G1VCbxuIalJHgvjp6J6LxMnAQs/QTl19ODZ
 EipPhdJw4rNjiRHRp3/lEyiH6gxvfQ2T1PImAp4CmNbqafgzE64xKdPotohfjIqkC77N
 bj6pXOZGOot6mUFKTTtAwU7mUNdPA6jkDwfsXu4C9SFh9A/xHUe6TaZ7j+q+lviCDP+t
 sxiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797594615; x=1798199415;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HV9JXyKC4Vu/3MtBbvq/ZUcx6m+i2Ln0q6GZ54bjU68=;
 b=fA0FjziNof9/tjIKM0OxciFm+MSf3Gr3NXJR72nUMyYDSJDs9VyTlkN9clpdCL8iNr
 /NKXn9eOASm7oFUHMD8RhgDZblBw7i1Tfflhjn8ygF5HuTw7GkKuZv3q5tpGjoaZ30PO
 SBRbTzm9I8AOe3AmtL12GLcRe+f1rrtTBViFylXjmqNP7qvGRefmceOoBjoC4T1DsdfS
 IZXC4D8V9tv+OC5j1q1ma4ZPE//1C1IzTJK5P+8EQXyVl3/JFiBMJJXzZM4yyPdX7PTj
 rAtipYPLIn3D7Z69aegygCoxrop4tniBYlIN2juoTboUxq1NQx0zMDUFMkPGqe3hYd8Y
 1+kQ==
X-Gm-Message-State: AB4q+uFlHHmhOMxfpv0qzc8PbjdRhg+V1jVoL6ejrlEx6bkzStf6h3gn
 1qFVE1aLA+ahqOK5tacp/MhI4QgAGbwcTsvIqa3xblY6Q2Ppe5zOsTIYwYDridvCNLGdWrLYQzo
 4YE2/LGRJ1VrjPbXupAjaI2kvqlZ1MuVKSIDEFl7CKA==
X-Gm-Gg: AZFdTZetxoP1c0VgtqBgv40bXlSdCUBTtHavuyBroQEPuxhjTDNry6joOx9+X9FuJ8D
 QArZLvDp/wSpKThzFn4CF+lMWJy5iO7K5U2XEn4A/y4EpYEDB645PVGcRWJup30jjGEg8pAwXIP
 1D4ulZXGZnPaJUT9JLt/09Oj93Qqw69WfmYa8I0zZkG4TTgfVWWViyDkFuxDp4dW1+X+0EL0hcZ
 medaMVSn7wvv9ab1EZsKLOA0LQjPgPRww0kMbeJsP3bg0CnL320etNf0rK6D9cKLQpaPUGIrmgD
 6vTtJ3YauQjNs1YUQCdGOl57PZIdjeEwiTFTJEs1tCTOW5GV5PlvuUmGr+YFOXQWiDeRcOddsRT
 n5QAsBB2rJQpRCt89YjuC5l+pHY3auFELeH+uwxdgtjvd8zENOJyGwTPxYUif+yMSrUdHV6CaWn
 3LheonKOS7/WuYDakoeCGT6NA92UtWFrE1abgzQYh5kg==
X-Received: by 2002:a05:690e:1348:b0:67d:aaf8:9556 with SMTP id
 956f58d0204a3-680bd5d8f1cmr1825570d50.96.1797594614910; Fri, 18 Dec 2026
 03:50:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-2-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-2-berrange@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:50:03 +0000
X-Gm-Features: Aa3M54rWvoopusGZKt4lLtn3I8cUmpIza3kuv2yT9ICSgZf8DjdsfX2KHR109Qw
Message-ID: <CAFEAcA9M7p=RYpwCKvNJzjU5hVMvQP+OY-tEZtwdXTWuPxbjig@mail.gmail.com>
Subject: Re: [PATCH 01/27] qemu-options: fix formatting in 'insecure-input'
 param docs
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb134.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 at 11:18, Daniel P. Berrang=C3=A9 <berrange@redhat.com>=
 wrote:
>
> Indentation must use spaces, not tabs, otherwise the follow-on
> text gets turned into a heading bar.
>
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
> ---
>  qemu-options.hx | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/qemu-options.hx b/qemu-options.hx
> index 5fe9d73eaa3..fbd3e005b61 100644
> --- a/qemu-options.hx
> +++ b/qemu-options.hx
> @@ -4746,7 +4746,7 @@ SRST
>          Accept insecure configurations requests silently
>      ``insecure-input=3Dwarn``
>          Accept insecure configuration requests with repeated warnings
> -       on stderr
> +        on stderr
>      ``insecure-input=3Dreject``
>          Reject insecure configuration requests
>      ``insecure-input=3Dcrash``
> --
> 2.56.1
>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

