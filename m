Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D05E606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjFsJtpE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMvJ-0007dj-Av; Tue, 01 Dec 2026 07:25:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMuz-0007BX-Os
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:25:14 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMuy-00029K-2e
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:25:09 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67db763cec7so11861127d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 04:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127907; cv=none;
 d=google.com; s=arc-20260327;
 b=Wfbccn88VguI4t7W2A32/ixsIvDnGx1FqCaAf4v3eUNepbV6jftRDPuJnK/hTdGGsV
 js2fZ/VhHszWg2gz7ogt4w77/wfh7SYX2YKHUbK06nW1hfkiaRdeWuD2v4kvMohmU/Qn
 GEmu97m3vwU1HXi+Jy9YMxYIWSDi0kk8qxduXwSx1yuXfhjfuJR2g6psPk16eo3+nxt5
 OehuA7qAyxrULCxJFvUYwe6GgnFDcc37i1pCmFZn/9t2frwTNGXdnhxIpcRLzdtOv6Kq
 7gBJEQvw7zFnlsh8FhS0KKb6/yW+XlGZMzaw+XS5wRwW1DaZh4Z7TZTfRmiv7wNCbshw
 Swrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=HVOMWIf9o4EiC2GsvZIPgULfXkfCW1uCvTmKAO/tfW0=;
 fh=o10I5MwrgSWx7GvmOxhgPYkkm1Vfic7kS6qM2KgXJko=;
 b=T4FD8K7vE7s/q6S35EBIn5GfhQij/iX6hEMRJi77sDUnDUxc7+W9iz/3tpm60x98u4
 w15pVYl4jhQn+jXLMaIgVIKYsgmYDsE8pd+GJvTHEMkmBlrpHU3d96LHVhKkiRoTsVXx
 hnAL+04UGPy0djC+nWoXRHJqLGbLly0heX8F3XcptCiigS3pKDP3H+R2fUhw6tGSK6z8
 sKpvr/xw7+3Oj6x2ZZ9TnEdaU5XzJfw23cfHrIJw23CDpP6bEfkDsJavoLssMmVz6GEa
 0RuSmfvzNNV1R1jQkdnuwhbw+xzZT3yN/oamisSHPg78VPyEoyFf/jJKsfPTJA+Jdb6Y
 32Fg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796127907; x=1796732707; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HVOMWIf9o4EiC2GsvZIPgULfXkfCW1uCvTmKAO/tfW0=;
 b=xjFsJtpEHp4r+RM+YLbREtllrF4G09VD6sGYxecVs/xvHJMpVkC9SOd+G+5fBzm0QS
 GzYbQYRO4aWDd6vnyFq1XB6HAj8iaQXR9YPvPyRAjzOUzWcWnWxHUG7wHbUe7qcFFPzE
 9A4mfrmcUHbfsLyBek3Gg7NIImkfzlpnFkqPCeKrPNS22ck+L0EpZkYm65dL9lI3zsc2
 FLrOTmpGCmroPBqnZc4PwxYUTW0AWdXQU4cZbhCgTKqSQ7v9jvrli19SHVd6twVc854k
 3c8zNh+FjuGohpNUiWwlesWA8/Iwc2ZadHYA+sj5nuI/KS9eQPnnH9XHGhQitEZ6JGNb
 +bdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796127907; x=1796732707;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HVOMWIf9o4EiC2GsvZIPgULfXkfCW1uCvTmKAO/tfW0=;
 b=mSLu31yzhLY6D9zDsbHaBGtHhLrHqMjipqsGYhP5iXfTR4mOiDL9Ie+8F5FvAz5p1s
 dt6a/BNs+l/XyOyKMl1k/4rlrIMgpxL5xiJoB2GA84znb/qqBUiE4cImMKfUSSWGAcel
 npGUJC2P1PrB9VsKxCeK2Wn+6G4jSyj2GE5WI/20rDy9KLuRnAtEjmjvB/eNyQlv8IR2
 TnsmEYl+KyNDx/Jq/ZmzuatShzCp1Lw1cUXXm0k8vsiU5skrXWp19+UmxF1ebMt0zlWu
 uo57pYQTiXuCivyYWTCHyMZSw8KOvLhtNaYTvk9kIOHt5gcNXrmGj5fZSlzWiEOT60cV
 OAzw==
X-Gm-Message-State: APuU4Z+OgrnshsT4SiMLQqDEFoTwbNwIwcYrxDOJkuE7XsIIbINpU9pc
 84uHj22YHdLb3WuIp9CZIZx6sz/ZVFYFLqGIPrjBtkkEyPUOUjP7QazLFwRlg0mKNaDuRuws2O6
 +Ca6RDTn7ypaw1aTDwEsjgxlIMmKp2EY=
X-Gm-Gg: AZFdTZcSUdnErbgu2Zl4TTRPd9VRwOgmo857ZiDjBUpaPWuubH70XmK/o3wcgT8E7Jz
 znRPsqiLgStvF35y9wey8OrXYcDEZxeg+yDsCjtqe+nBNxxftEpEUOneXXAFLnSy0KmMwYggmXe
 oNS+SyKWIEXA5BSZAEVfpS6f/U6PMVbnV87OJCUckSfNIl6DtcHPdnX8I9QoV/eq098fDrZx7Q6
 fLKdoi9nEl1XIjuqT37VUOijB9i+2i98lyB0HVJO2jMrRvGHW9F+IynR36lHwcE/2OBN16BW7Jf
 bgqCi0CIYrN4JnQv7NXKwP71Sb38GBfepGSxrxhYKFxmrInC4RJmhqPLwPyAbkIAfmD+3R25YWj
 YDTfyyzD4KFCjGoSQNk/Hxws9wTlHPQzgrk0FoZe9YNkFP4dFt9d4RhMhbKP+BQwdqiSn7rU=
X-Received: by 2002:a05:690e:144f:b0:67d:bd3b:2879 with SMTP id
 956f58d0204a3-67e314ed697mr10512696d50.42.1796127906798; Tue, 01 Dec 2026
 04:25:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
 <20261130-ppc-resettable-v1-3-dc9f7fe881e4@gmail.com>
In-Reply-To: <20261130-ppc-resettable-v1-3-dc9f7fe881e4@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 20:24:55 +0800
X-Gm-Features: Aa3M54rkvyIup3QR0ge6DjaVltoH2YTPb0ScBFKohLBUYL2psreVs2hguxpGW0w
Message-ID: <CAEUhbmVF1cXGynFJy3dGrFjV2gHRG3r=SuSeZ4+9c2k8TPAjYg@mail.gmail.com>
Subject: Re: [PATCH 3/8] hw/ppc/ppc4xx_sdram: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Amit Machhiwal <amachhiw@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb131.google.com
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

On Mon, Nov 30, 2026 at 2:11=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly
> on the PPC4xx DDR and DDR2 SDRAM controller models.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ppc/ppc4xx_sdram.c | 17 +++++++++++------
>  1 file changed, 11 insertions(+), 6 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

