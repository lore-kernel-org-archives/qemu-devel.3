Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C60606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HaGQMt6P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYFRn-0002Qy-B1; Mon, 30 Nov 2026 23:26:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFRl-0002Qh-JO
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:26:30 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFRk-00049C-87
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:26:29 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67be4f2f4d4so13242473d50.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:26:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796099187; cv=none;
 d=google.com; s=arc-20260327;
 b=Znn9OLXl2zHUgOKVfrZUKuqpTMDLQxRkOtVRbC9Vowt4YD5caYH6I2FMgvRkEifU5x
 M3csB5AMb+ZauPr8iIHVpRh+ZYre4DYhadYEA6TCkfOcCwxGnu+8zKWdEkbOrLI3m59m
 LdNL6n5Py4ehmCQlomXkDkmDoo3wFw6FceG/5JPDxnsRr36y64YuttlK0X5LOgyl8ADP
 cP+RVfi9zPwX94EIM2Zz8e5YHm1+fINEdjuAl901XvR+v7VEV79RnWxZBkmstskYDFKV
 nlec4ZwlK9/bgclFIKtCtoMkd8zLQW148FE+kc+Qwv6k1ufwyArJxxEXG8dxjC7f1zBo
 Wcbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=zmFbSAp57qW55tYlXaX2kY4E73L0OCyIrdRX3EjcukU=;
 fh=85pFep1+OEAKKl362QBmp3fTZDyeMSwgrqEBKUd9duA=;
 b=ERMd2QnLepmaD0azJq3mil2BjuWYMPL0SC5oFgOXTCddH3HFE1id69WcLH8HaG9BvI
 9jDJqjIdT8O31v9anVeKRL7QKaU3fjOTOR/vBPq3vnkBdDTdGl6jaOccTEjNuWl8hZzD
 px+NGbXv+gIgti+3rABcChmgzxXHRNCDO8YXpofWvRfxULykYuVvKXt1ojvIArIOHDxa
 TotQjig0VHPIIfD3l2qfcf/sX6HXiLEwVl4Il8MdWUqXzX9t54HfbHSUP9YaVgekH85C
 +8iM4+JdT4KjuyqqIhd5t5tpdBWN6GT/WuKajVreN7EqzagwKhTFjGG4tiUsYm+V+rof
 Kf/Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796099187; x=1796703987; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zmFbSAp57qW55tYlXaX2kY4E73L0OCyIrdRX3EjcukU=;
 b=HaGQMt6PrD5HxK1A+YYLRvxVFSd9aSxPngIVc4U32mk/QtRKkNZ/OAxMu7Xb18G0kk
 KRGsmbnfACfTueXvx8mMkfFU/87KX1NmDzUIuDW6ZkanvOqLXzLIE7HlkjKzhkOibA0z
 sthTa5bBVLsBY7y1O0BaA+71GkNkRe2DgCWMQcWE4CMgzJQai7Dhu6GIz4dp/8HJMJAF
 vMpIRZYuwDlNXFVR3idBvezjhOZEkpoSiJ4TjVAih4/vU55O2z7tu8zjCxjApkrrrJd2
 kshBm+qVnDAbS3IP19ne++6ND6Rl160WIfLRbqtkMWQC8mOQ3ugtVGJfSPctPgR/QeOu
 iq0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796099187; x=1796703987;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zmFbSAp57qW55tYlXaX2kY4E73L0OCyIrdRX3EjcukU=;
 b=W54/ga8oWZv8mL2ztE3sJ/4dkn8BABkfQC0e6DW9Zt7jb57HSkyyCowmD8ROOOgstY
 Rxcolvmh/quKidr2MOKbkey2VCNxu3cBzrvqtL3Nmlxd8PSI/8969vnb7DGDZv8Y2v2Y
 lelzp0khjR8W0vNP9CPgYfgEKJxtQB7igDosGGuWlK2M0b3kP3XSagmBSoC2cvau7b62
 phKV9MkViFz1xMDB8lWJLtPB3ScY9Q/Np5my4mwuy4RvMz7tBEm7S7AE3wDkOxNms8C4
 8Pf/ajA+jtm4RQUXSiqZUjVh926iZlFtvoIV7WZ7l44nM02yJRp26r5nwANKvCrO8DIT
 Ss4w==
X-Gm-Message-State: APuU4Z866pMbSB2w4bUBMkUtOZ70IQ2JpXWUMeU1FsY7j79f7ogsWbTf
 f0uK4rmmHCOHNmZ+GJ+ry5zmISVeQTcVlZYh7cBL/VbpQX7elsFMw7OxiF2o+qYdBQWpAL7QoAl
 hOOnZapkvzAbHnkf1YfXq5jErwyJqUdI=
X-Gm-Gg: AZFdTZdQWSCuvhl0640jrGnAtl4y7B6/XxFXmdlIRC5+gTia2VBhNQovz3iEsbmEcwN
 a5PIScNBoRnqIl/2XUFJqMnJWRNTX0fXr0VXMvJekN8y29O/de8N7t1etMh1Lorn8SLaZ4FWkJ8
 3fntJx8ouERRQtsMLssOUzCI4bRVZ0Ws4vEGB1JkQOMbHJcP96oJAsu3SJHO/6eqZ/nMarjiUuc
 iQoNY1ToSjYUygMG4pEBwsiWas+Ti+bweX1H959k9ZhYhvKawEaWbZGuoUuIMdCtVJSvBrUcVvc
 ezUtQAs0JfoiID6aq3LDX2nKmfW5VvAdxQIcqYjH25a1PyNijVWVppheCCAtz01EbRgtDujpq+w
 Cb8ZHgOhFHlLETU8HaCIgMEh2lqC/Pi5K9IxOI5nCykCDvxXAo05SnN42bj2nIYDYaw2p
X-Received: by 2002:a05:690e:4406:20b0:67d:e707:d67c with SMTP id
 956f58d0204a3-67df449a6b5mr9857257d50.74.1796099186903; Mon, 30 Nov 2026
 20:26:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-s390x-resettable-v1-0-84ae89a7bc53@gmail.com>
 <20261130-s390x-resettable-v1-1-84ae89a7bc53@gmail.com>
In-Reply-To: <20261130-s390x-resettable-v1-1-84ae89a7bc53@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 12:26:16 +0800
X-Gm-Features: Aa3M54qAkOHz7mgTxA7oVblOov7TxoQedp4e-xnAXUY0V-3Nf9mUOtDT87vE7Lk
Message-ID: <CAEUhbmXUJ-c+o804qUkK=2r4rRCHJqqh554Gx2ou_CdRe-upsg@mail.gmail.com>
Subject: Re: [PATCH 1/4] hw/s390x/sclpquiesce: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Jason Herne <jjherne@linux.ibm.com>, 
 Eric Farman <farman@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Ilya Leoshkevich <iii@linux.ibm.com>, 
 David Hildenbrand <david@kernel.org>, Cornelia Huck <cohuck@redhat.com>,
 qemu-s390x@nongnu.org, 
 Farhan Ali <alifm@linux.ibm.com>, Jared Rossi <jrossi@linux.ibm.com>, 
 Zhuoying Cai <zycai@linux.ibm.com>, Joshua Daley <jdaley@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb132.google.com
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

On Mon, Nov 30, 2026 at 11:16=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_SCLP_EVENT does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/s390x/sclpquiesce.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

