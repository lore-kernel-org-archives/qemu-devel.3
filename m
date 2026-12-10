Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2853A606A335
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=StiJkKF0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdSd-0007N9-2U; Thu, 10 Dec 2026 07:41:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xbdSP-0007Lq-NQ
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:41:10 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xbdSN-0006Wk-Vk
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:41:09 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bc1c1fd5bfso5491355e9.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906466; x=1797511266; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=01gz0qFgsuKeo93aP7FslTNcT3ncHzodqasdwxj8gp4=;
 b=StiJkKF0Ksj98DXdlTNnfKcmYwDk29Ip2hQQ8IYggfjoHliZWAabN2LUY7KpQ/EcyV
 8yyx7pIYKlDlFMC9vJTw1angEdPqQo/t0kqC5I4F7ZWGVonRfmoicjBkhSiVI7FzHW/d
 8Wst0VQXmmgYHfDoRU851F2SwcUy4Bzu/mqDssQJkjbOGQYotfWYtgzi75/X52z4VxWX
 KELTHjWn+ykXeIcrOho2SSUgYHAnLVyAiIN4GsEwSOdr/0BoRDoKx+4276wObQ0x/1w3
 3VVzVDA62kkliSkfi+hshu5Qm5c07pC5t9wSC/+9OtFouJ0SW6gwvoZk55zy7xHinkhW
 e0Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906466; x=1797511266;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=01gz0qFgsuKeo93aP7FslTNcT3ncHzodqasdwxj8gp4=;
 b=pN8sXcfdZkiq1KFiX+aS2Kt5BIHK92fPjcTcrJSCEaV5UbRCXIGYiYr77cnmfc63nv
 06v7MZ30vHM2OvXEvml2KrNKT9akudz2Uwk39Kivq3n1vdXsUD75/5QPPkm/NjOM8z0m
 Ch362u9FnDbCiOFRZUbenW4gN+YZq1Oat9Kzght2BLKbvy/RhdMeqATNUC76RmnU+llA
 nurBT0FbXF03HloZwDhfOXa4ejg9ApskT9zH9JmR2nYld22UMW+ZhhNqtWS2WiLFn3Dy
 olWkJ5Z3FzZcRptergBp/fQc/U+SMh5GQvPHnnsvskdfAUdNNlFC5MCNzRrxrofEauXK
 ps2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFROo10BI8tTW+aqw/DwgaMazTT5rK1ZnWtr1+KSOQeKsuuC5Y4umkwa/MA7mVxg2fkmCgxiXj31MFj@nongnu.org
X-Gm-Message-State: APuU4Z+wXySp39pJBWa0gj2rnyeSpxwKgePKTXyVxGVLOkuFPXp2VbF9
 AIcwqvWPtbqXzxptcAJNJzUZAPFu00UiXQlDuykoge2wYm2b9qRW/YX0nGFKUS+2IdI=
X-Gm-Gg: AZFdTZeABO7wCpeeJ4ftiSguslCUuvk1v33vQn7JflN3n/sxdwC5LWj/X33jSynw4ki
 iLwgF9ij5OWaxMlAGMaMLNY9eoXy+ZEl/DxPid12TkNPZ+meyJRjg249X2mNka4FP9cWxRKItvR
 QD8bhVHw/7Q6i9AYm/ax5YD06yZTnbiPlJjR91BX84/Ljlo1A11Z1LvuahW/V0RrPo5Hun+JJI9
 K12fww3Ff/x8exJfLxTdT1FKEjRO0OoHgFeWrt9MOPDEIvEDNtoA3/KBYh5K/ljzVUfyNp1SczU
 MZamA/xPRLLrSRCKRvlCFuTSCXd6iYSlLmHtIz4+YHEA9CYOl5DCHHjk3wk/AGtwGSkRMS1FAqa
 ELlUSPGNXWkXURorkjPtIDXGtSCcAnMxZARAoIHz4bUT5KgOp+1zlOoT26/KHXSXzXTj+DwxTY4
 ngydA0GrQ9giw9biX7PREyIgQNn1ghwCI3fBB3uxjyo9/ZsSLLv/GMwsCmWb3Qxm4pQv4Np3BDr
 6RrgqGa6TX8iLDJGCMOrmwqOnUdTErbBQPQpMCglI+cqa8ADFySc1Yd/2U4O4aJ34jYS2qRSRF+
 aBGSiPtDAjaPyi62JBsggEAhOBDK
X-Received: by 2002:a05:600c:3e16:b0:4bc:200a:b664 with SMTP id
 5b1f17b1804b1-4bc200ab73emr25389945e9.2.1796906465750; 
 Thu, 10 Dec 2026 04:41:05 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ad29bc3sm37605445e9.2.2026.12.10.04.41.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 04:41:05 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id AF11A5F87A;
 Thu, 10 Dec 2026 12:41:02 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Thomas Huth <thuth@redhat.com>
Cc: Gerd Hoffmann <kraxel@redhat.com>,  Richard Henderson
 <richard.henderson@linaro.org>,  qemu-devel@nongnu.org,  Daniel P .
 =?utf-8?Q?Berrang=C3=A9?= <berrange@redhat.com>,  Stefan Hajnoczi
 <stefanha@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,  "Michael S . Tsirkin"
 <mst@redhat.com>,  qemu-stable@nongnu.org
Subject: Re: [PATCH] hw/uefi: Fix double-free in build_trust_list_authvar()
 (CVE-2026-149289)
In-Reply-To: <20261210092835.234286-1-thuth@redhat.com> (Thomas Huth's message
 of "Thu, 10 Dec 2026 10:28:35 +0100")
References: <20261210092835.234286-1-thuth@redhat.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Thu, 10 Dec 2026 12:41:02 +0000
Message-ID: <87pkv9mhpd.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x335.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thomas Huth <thuth@redhat.com> writes:

> When gnutls_x509_crt_import(signer, ...) fails in the function
> build_trust_list_authvar(), the error path frees the "signer" variable
> with gnutls_x509_crt_deinit(signer) and jumps to the "done:" label
> without clearing the pointer.
> The "done:" then calls gnutls_x509_crt_deinit(signer) again, operating
> on freed memory that has already been freed.
>
> The code can be triggered by guest code running in kernel mode, and this
> could cause either a crash of QEMU, or in the worst case, with exploiting
> some other bugs and heap grooming, even a guest-to-host escape (e.g. on
> older versions of glibc that still support "__free_hook", see
> https://gitlab.com/qemu-project/qemu/-/work_items/5142).
>
> Fixes: 3e33af2cb306 ("hw/uefi: add var-service-pkcs7.c")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5062
> Reported-by: Kunwei Wu
> Signed-off-by: Thomas Huth <thuth@redhat.com>
> ---
>  hw/uefi/var-service-pkcs7.c | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/hw/uefi/var-service-pkcs7.c b/hw/uefi/var-service-pkcs7.c
> index a47f36492ff..6de92f24fd0 100644
> --- a/hw/uefi/var-service-pkcs7.c
> +++ b/hw/uefi/var-service-pkcs7.c
> @@ -281,7 +281,6 @@ static gnutls_x509_trust_list_t build_trust_list_auth=
var(gnutls_pkcs7_t pkcs7,
>      if (rc < 0) {
>          warn_report("gnutls_x509_crt_import error: %s",
>                      gnutls_strerror(rc));
> -        gnutls_x509_crt_deinit(signer);
>          goto done;
>      }

Looks OK to my eyes but there is a lot of goto's in that error handler.
I wonder if this code would benefit from some autofree cleanup?

Anyway:

Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

