Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00338606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qmt9B3jC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeBG7-0005ua-Ez; Thu, 17 Dec 2026 08:10:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBG4-0005u5-Sy
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:10:57 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBG3-0005yr-6x
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:10:56 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-6806c12999fso673386d50.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 05:10:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513054; cv=none;
 d=google.com; s=arc-20260327;
 b=fHP7oiFL43Boga9+2vxBVG9tcSdb0gp7zhE83s8PXvKUjg9PO+qhOru4s2qCj7E4fB
 832TlXVbiDM+hVTjPbj4VmxsRF4rZTb1O5csrWGSgOoBlKfmSfA+LQpQmL7qXzka1LGp
 Bk8m6+QcX/CNJXdkxCa1uRiJ7vsRi6WTlgUezhkf2Y8ZFnwFA9KRB1n7wbOAAYAqxay8
 tlWeKJ8vvRPYyKsie2rw2fGRYNRFFQppm09bJOho+tgbVejYQ5IPjHNhb6sEpzv4dgnU
 3JFuKmD/NWdTfrzaxi2eyes/xNxRF4K/pNNqorHbrwL0Ea4dGxafPHVUq7tmWZUij3G/
 hnKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=wG/6osWvxGoyjFsfxHzMMD7GD9003div4iaZ3cMsPIQ=;
 fh=xIkgGf47c94zMxU22W4LKQYJCC11i/w5q2svqaFfTnc=;
 b=Xu2uI58o6fawLgWr2bAQRsUOwdcqW1GR6ObKvyLK63Ezju7ugIFPwFVtkK/rPWclFA
 8U8w6fRsZSAfQZpvSUn0NSilCLnsDn9WNFbcd8Akv01CwKQtAcmBKXWOFfgtVWmg48KF
 V9838Nya/A/jXN+R3E/9rVHR2TkXvkEy7qltyaJIf+oKiTxdBfi0yPDxH4BfKG8yPqfk
 Pgm6jMn7dd5T4ST2PADcYrKL2GKvSWVoetnDRRtEc0hQPafDY0kXT44R42OQSIdG9T8/
 AHZiPWZC5GVrc8aF/vrTQKIMummESR90FNZKdbycU7unb/lYSkepdmCPWnPffXL0nCzZ
 eYHw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797513054; x=1798117854; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wG/6osWvxGoyjFsfxHzMMD7GD9003div4iaZ3cMsPIQ=;
 b=qmt9B3jCGCo027j+sya44Qbgek1k7/oSmXS50Pjx2iCbj1FdUgy/OWRo8K7K8aeGms
 g7sYF4K+CfjeIUa9e8a6Bjh0prIKObEfsp6hI0SLrN8LPjRqOgxGBoAyxscCN82Q/2/C
 LcnBm2s6ql8gZtjvnBiujwl7zv7diMLWc/gkYkbFkHcd59Q69BL3UP/wqjBMwKo9SOig
 3mjx29d9Hivr3yM8Qnq9217CuLDMUqO+bXiYbvNelzs9RlK6M6j/ehbYxxVxZIucLaJ+
 toEWkrG9BP2CMhHCXqBH/Un38rYVygrmSHcbIPv/c2kJsRQh6taRmlq/uZYjcgnEDLg2
 B1CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797513054; x=1798117854;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wG/6osWvxGoyjFsfxHzMMD7GD9003div4iaZ3cMsPIQ=;
 b=m4EA3t5KVTyczYGCbAd9c6HAryJ/bHg5MGOr8Cwp21HCEuhUoJryxYi+hDAptv5jlI
 OC6qaHv2d7dsCpz+zH3fGwnypbB1jjJx9GJnONmvG5JIarH2/KvtW3G//wWtJD8XEoYF
 J6cGsupiqSsPoshV+JfNXgf2KgGSj5SRZlerJh0eUN9ngXx06F2S4jPQMXBanunguope
 lW4rpU9gRMahbwzy78DDFYk2vXlN073BHU6d5pY+pkt0nV0K1qy3xbaxshf1VWOMIm68
 QQRxqqqKdil5De0PbP99idyPNsdnsxH+lnr7FWXm3joNAtPnQIWZdWS6R2Shcar5bBUq
 DEvA==
X-Gm-Message-State: AB4q+uHHIyf7VNvHKg5jGQUi+WW+zxnj7OVLXA4yOw42V7pclRaf9QUM
 s5yw3Lp+bnFg202hSKXov8d4F+ho8dEe3+pl2fh1lOMHti1/CsmaMAR1h4STbTJfbq0l1R49yvN
 Can350g4rd4Zh5C3c7qzV2ctPicEvJ25+rMFGQcRMyw==
X-Gm-Gg: AZFdTZfz0iaka9f8EUdt6nqknDtTOJQf7yMwtQLXYNSEhxWpfz/wc+or6Wk6Qi261DN
 8kuWrcG305N2rG4S8I8cvEzv8IocjbiYVdWM3/meRvVkfovyRdLPsOO8KXRAVQniFcRU/Y/CreE
 sBCkmWbVraTwuPjJh3cygoLxXwKqfGDEYtrAE9i0+5NYkX1vexRXpUBaJ2xsM9U7pHyfIrzChuT
 2em2oa0ynHoT0ECNm0eDY4l9sI207z4IpEoN18GGlHw3X624pps+rpD5Yf53zz34vyi0s8JYly2
 7AH/Xzmit3NKB2l6Y1DWmrDG2Os8b4JQT0oWWiP2jffSJJMJJGuIq2LK+a/XOPT9NDuRED4eoWY
 374eDXZpg9FM1xwdBGO1wb4mklsMFVzPTf5KuJaxESD8Vv5Qtvzm9nkam165mB330WJfJ9Qp/9p
 SjvxSpmII5EAZYhJuiaAAiJGrx/SdAFnWqFbDTk/DMXLI=
X-Received: by 2002:a05:690e:47a0:20b0:67c:1d73:fd3d with SMTP id
 956f58d0204a3-680bd5fc260mr497356d50.108.1797513053542; Thu, 17 Dec 2026
 05:10:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130204811.60370-1-mohamed@unpredictable.fr>
In-Reply-To: <20261130204811.60370-1-mohamed@unpredictable.fr>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 13:10:41 +0000
X-Gm-Features: Aa3M54pJ5qM-XmdaR_v_lpJgdOLWrv3ZKj5Geq4mSkKDTolM4mOY1Lxb5NYTEPc
Message-ID: <CAFEAcA_6KjQW8HhLffaSXt_Y16_hYAsWSAA230pn=cbb+VdXzA@mail.gmail.com>
Subject: Re: [PATCH] hw/intc: gicv2m: disable KVM integration when not using
 KVM
To: Mohamed Mediouni <mohamed@unpredictable.fr>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb130.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUBJECT_DRUG_GAP_L=1.561 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,SUBJECT_DRUG_GAP_L autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 20:48, Mohamed Mediouni <mohamed@unpredictable.fr> wrote:
>
> From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
>
> Fix an issue where KVM's irqfd code path used
> despite KVM being disabled.
>
> Fixes: 9718e4ae3 ("arm_gicv2m: set kvm_gsi_direct_mapping and kvm_msi_via_irqfd_allowed")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5022
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---



Applied to target-arm.next, thanks.

-- PMM

