Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C02606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVw3tg/J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYEgj-0007zv-Bq; Mon, 30 Nov 2026 22:37:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEgh-0007xf-CP
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:37:51 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEgf-0004ya-Ma
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:37:51 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67db6d4054eso12602120d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 19:37:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796096268; cv=none;
 d=google.com; s=arc-20260327;
 b=V2U+kgQwjEcoJFEdQbFZEp4vijSoUWJ7wZ+3paVh1RrCZsvcUuOlZZqCy7balYze6o
 FCqBkaqflVy8/kK3FqQahRTZsYK8lHXbQBjSkcwNL9rqdfy443HyVZFHWO62DQzUEXKs
 6pfgg7Nwl8Rc1t4SjFnILb2ocjxL+W2UTWfxmQFJT68y+8ZvfLQDKv8eTejuALQKuBs6
 tJyg0w8w5y0AHUBwvRmcSc+yU29BKVvkvMMBYQBGIQtmU3P5/4+KZi2oxONrgAmMl4HZ
 qJmWzSzGnDu7R0CKgHWrZgS7fUBFAIH4JHmPfVmmnJ3P2jOTBR2Kr/79SxYZm3zZvqk2
 zcMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=NujJ7DH8k2PsJOFPiW4yQiZaWirVZfjJVlM44KCZKRI=;
 fh=ZjyarA72AznWKQD+lUoLpapYQuxq/fLgxE1G0Bmyyxk=;
 b=JV2KQIqKsFeVjbaPTI+6E9gSWaQmR4CLT3hP6+mTTFksdT/nwO9vadnHRYsJTy/5Au
 1dS2HKhn/RwQp2LkxCSgb7A/SizNkvwRSX2nrdc3vxPU0C7I4kJIvzwG3SNpMIdIerIP
 xu30wqoQlvzIn6OMrtpHU7GUpEghbrw0VViKRaPO1qib1YH+3sXTkbK8+4QEVVu4+MXI
 ZnDIpshbizGk0GrZa1BHlxPtKpmWCFLnuKYrVFKBJ+WS07SBY9x9Y8TPi91AEhAKLqvT
 ToJLvJKVsJeMyjFmETfcZkpYGBt2QPlO9f/zeB6gcYHA7/z6Gd01RxNhu002Ceks/mlQ
 4dIQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796096268; x=1796701068; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NujJ7DH8k2PsJOFPiW4yQiZaWirVZfjJVlM44KCZKRI=;
 b=SVw3tg/JNO5ZvMBB0Oa+GBIFEJNPAeXcke9rOOTNrHLbdcpRWtdYkMcuCrqSQk+ap1
 DnNdArA/UKQuejDvkh8NggyF3GS9DjEJdNK8HEF3GorLkzq0JumL0mNHRiN+4GaaZgmY
 uG1TB0UfoseOaQBzbF3WBAIUvxJRbrunc8SXFw4nNT+W+qeV4ZTE0LcnbH/qliqRnd9N
 fekVKPSQamTYhbTm24nCa35zJ+oSuLfSnZvCtg472H73bbdAvaZHpHyYTerHqHEpXIT5
 sr10om4BKWQnE9QR50waDRoZSim5LmjEUbMP7yYR+sgEdLwYi2rh+Lzpvi9GpSTc7y0+
 G0OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796096268; x=1796701068;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NujJ7DH8k2PsJOFPiW4yQiZaWirVZfjJVlM44KCZKRI=;
 b=FubsQ8l8unF4okqaI0qu9Miq+BLYQNZYOyhb4lIlNno4o/7FpYU2DtmVLibH1CvpW2
 WNu0PvsDmuDpV70zVQvrrIbOmhuTUiUv+bnMELaX4ALolhXedOEHLZgFvGkm20w6z27A
 ceYgIfNTWsooigNkCkuLEHFXd7xK15jCZDLMJeZV/gAqloiFy72ky/Dn7IKGePJafUSK
 O2jf8SQni4Yvjv9tQwqa8CtsQwtVQ0S4rxvk5kDE1IRzPMjddOBiUY6QfTK5XyFDzCLq
 8jj5F5s4UPOa/OCqFpr9quANqaM/m0hVH01VqgMbMiUhI2DgD2R2kiQwDG1aEqFEr/HA
 Y0fQ==
X-Gm-Message-State: APuU4Z/Cu+htlPzqE6KxNwFw4X1x5BfVmsNcDz+Klvlq/ln55Gc+9Dd9
 uhIRLVwJWCcjMVch5u7fVn705FIAQ5KYYYWQVutcATFz/fFt9yLHKHTEZo4UWk+DVZNIX/Nfv2J
 E1VdNlBiRTOMS4lKZGzsS8c6lzyEyYao=
X-Gm-Gg: AZFdTZet3xLwSa54IQp7yLuQHmxBDWpIPLW0YEqiS+hqpnUQpQUcLXs2HDbVIYVAa51
 RxZq+PlY0KWoNK2aI0z1/6Kfs8UyAV9BJ+UkojDsMXbNIQlsomHb54LGxmu9a+qxtKxdUN38wVw
 ZFeREqSZLY1VxIHjO+NuajPu4cM+SFcZ2z2qKWmWEwj7Ian37doL8NSoZ+6v5OYwk3GkTlriR4+
 +QwSGFRcfivgNFC8Tn9yJbovpwaT3XpbiMIJMSyL2srMinaycTrueyevu9rNMOdTJHAZKc75ODj
 P54e32ZUBzFeRBAyF8JFAOtLfEDpgwH4D4U0VADcOB6H2MxRQ1twKEOX0cXDuorYGr19iBpj/LN
 HjKHD+yEusvsmvCwFSdfdgtgh2wFWOXCQpZvunUcO4WSk1rMzuwDRXXOvuqhkiAbXrzU=
X-Received: by 2002:a05:690e:438c:b0:67d:c700:547d with SMTP id
 956f58d0204a3-67df42bcc4bmr10239758d50.13.1796096268004; Mon, 30 Nov 2026
 19:37:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112-pci-bridge-resettable-v2-1-a555b78a2262@gmail.com>
In-Reply-To: <20261112-pci-bridge-resettable-v2-1-a555b78a2262@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 11:37:37 +0800
X-Gm-Features: Aa3M54qSdJn_EbLtOE1aoBBTE8f_5Mckx3L6399um-zcq2mdWQAmm1JGeNKfpB8
Message-ID: <CAEUhbmWJTuMzA5dkR+SQUbaRpBDo7mBF3cctfOeaA5y90eZCGg@mail.gmail.com>
Subject: Re: [PATCH v2] hw/pci-bridge: Convert pci-bridge to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 Marcel Apfelbaum <marcel.apfelbaum@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

On Fri, Nov 13, 2026 at 6:55=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> ResettableClass hold phase.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
> To: qemu-devel@nongnu.org
> To: Michael S. Tsirkin <mst@redhat.com>
> Cc: Marcel Apfelbaum <marcel.apfelbaum@gmail.com>
> Cc: Peter Maydell <peter.maydell@linaro.org>
> ---
> Changes in v2:
> - Set rc->phases.hold directly without parent_phases chaining.
> - Link to v1: https://lore.kernel.org/qemu-devel/20261112-pci-bridge-rese=
ttable-v1-1-ed36c7b26fbe@gmail.com
> ---
>  hw/pci-bridge/pci_bridge_dev.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

