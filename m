Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A84606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgBHQCcw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHsN-0007qu-OY; Tue, 01 Dec 2026 02:02:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHsG-0007ZN-F2
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:02:02 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHsD-00007d-1D
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:01:59 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so13785506d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 23:01:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796108515; cv=none;
 d=google.com; s=arc-20260327;
 b=AmZRQulQJhWhiw9Il8MTdA7rtaznRfN2azUK3rmJIj65MXTg18oddKFUJLUXdhaEVt
 3CUiUDdOMXvdhabi6hjJ3EphURK+wt4zuyxeHTW6GyZ/2CW0OW3K8TcqyQn11b3NwUjT
 rlWEMDXU6Zprx+3ODVm3QVgm9FlD3b1NJlfX4+hPCr2kw0hq/Km0dTT95cXGW1BSMOhm
 GriRaKX8V6+CldXo6kc4Wcoo+pybZdGQN/XCQ9tEjacaRarpYPuMqRp3ZNYmSvd1C2Ek
 riAnHa+A1NFPD9Y6SVenRemuaDfCEMzuTC6ofk8js6Lcd2CRlFZLisz4l3A8i7eB2Qzw
 MlLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=lpvG3GbP1SidH9DvuBJ136qpHRt0UrFO5mp8PDiiHyw=;
 fh=ukIoOLm5FTfPMvmaVr4XYHEPSxPSesA4wmTmJxyXQRE=;
 b=TM5nlNhhAimcYODQSLAuUgvaj1xdb20081yw1JZ4XObqWJpEs3WkuHpIzqK9fge36u
 9DxdzGtcld02uwmIW7fGnsX2U3FfzFHHDybVCRM6BBXmmSdEhv4qfLnLPeC7Pj0D+QaU
 f27pH/ZQ4mlsVMqky6RqsRnZTfjuYDlZrcOA+h/UK2ZWND6E1VxjNIjtJQ3I7855huXp
 Bc74FicMQuVl3rjfYhliUhQp0H6bBsWeDxSrur19++8MlNgQnWYQzm+OuCXDmGPkL8DU
 PzXR87ikKazF8U4lJ1u5Yujdm8JZjDO4zmWL7fsc3EJb14epkWBIGVHf5yI4Ni1jkI6U
 hRyA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796108515; x=1796713315; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lpvG3GbP1SidH9DvuBJ136qpHRt0UrFO5mp8PDiiHyw=;
 b=fgBHQCcw/ownSbaMQuOtzAiwPJt2PpLs8iFcEQBGlSvPBZBq8vLKQ97fqgumJlVRiU
 wjaI9k96m8RFPRi3JpWqfpm9KfCQsDCjO0VgmNzQNFgwUiqTwgCxILYVNJtFohCIbhhZ
 5PQTP6I3VA++FFv92jP3DjdZ3hTlMvsLMf4eoLdLUDRpowBbVYZtxCaqekYm6FlSV23C
 7BJd2cM/ycjVYzos/UXpgKCClp2kkhK56ycKJK74n358WBJS9vQY3VKw4V/Ys2+MP8VR
 chMiOVpK82fyUOzSfXVbkUVpv+oBk/HBXS3FsHDa/UrbErDtvajqp32rUtRlh1Rf+fSe
 uU3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796108515; x=1796713315;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lpvG3GbP1SidH9DvuBJ136qpHRt0UrFO5mp8PDiiHyw=;
 b=TRa24b3xTB7j4ZEhY2lEtZs4puFxbbh7a7S8pMt4ABj6M/5j78XmBbxnTyjP6xovcj
 jTzOrppv4M+iN81QTnsScvbi2j1QSk3wF/I40SNz+YwF0xHxKls88no+lQN0fFTE+2Es
 vFbqpbLcpZDFdPfXkk52a6RY64//Ej4HP8TGlLVDcSoRFRX3V4B3oyUWJFuTEHjhRcHM
 5T/nMavv+QbAq7P/x5Td0FYg5DUphjyP4Eja2tqYn2ZpM/bAyF+Q8V7XtfzLWv3Ka2Ta
 W1rWx85ckeU49F9dYeuZNz9Y9VoxpVEaG/Ju0nr/MoXe8WALvWav5Nyi20TscZLqyU/A
 Tmuw==
X-Gm-Message-State: APuU4Z+Ikt9GU6D9ROSFsd20uUts6VGY0Qiw7Ej1Emc7WXwaki7582LZ
 ZpC8S+XdcYnslO500o1nBuHxuwJkoklw41kq01GoLHTQAmSXvswyv4x5dIW5HfuIorNvgxORdVK
 XUPsApWrMZOBvasg00+9hBuGIxyQzwOU=
X-Gm-Gg: AZFdTZeI9nIxJkkOoAGS2ak7E3wCvIc4SulGOP3U6YXbQBBmFLyrTsJXqg7LO00td4B
 hX/JtXD+kHoqHlinUSCGCpAty3c2zs0hd39vvBz7ZP6ik6pPYf/EYiMasPRVVRJo3m1ZIVVZ6K1
 rzERjj1syMcBEJxKr1c3LCzYczDPjwyH5BLeAP0GIkT7JnkBug65bNScELKs0eesD/jcsq7td1H
 7kW6JN6UtBjuMmOAtl/7r6kC7AEMgPOTiHZNXDu8PjPMOEHZlMji8DhtFT2tYDobsKuWvijvVnc
 WzN4l0TXR3SyyWcz1dWKld6aJ/kyYl/+A2lmcaULumhHzxBuYL5ImIO2olB/Lm+PQICltHipevB
 Hma02KWoBOchMnE66g/wPPOU4B4tjqsAXxiHdTrtaWGUblZDvm8Z2oPXpy9njIaOqgqaWgaM=
X-Received: by 2002:a05:690e:801:20b0:67d:d7ec:58d with SMTP id
 956f58d0204a3-67df443b41dmr8102723d50.80.1796108515121; Mon, 30 Nov 2026
 23:01:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
 <20261130-scsi-resettable-v1-5-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-5-5ad16e5754e5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 15:01:42 +0800
X-Gm-Features: Aa3M54qY1dkihFUiRvDkb1KGRdKRaw65RxmDUf59ZeDxN48Adv3g-xYPJKzOuo8
Message-ID: <CAEUhbmVevWdVJ24F2trnrZTPbrXhGobfwEY+1LDECsFvVJOQKQ@mail.gmail.com>
Subject: Re: [PATCH 5/9] hw/scsi/megasas: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>,
 qemu-block@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb134.google.com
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

On Mon, Nov 30, 2026 at 1:15=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_PCI_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/scsi/megasas.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

