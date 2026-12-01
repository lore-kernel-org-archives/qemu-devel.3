Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02EC606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YpnmVRcg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNWS-00074j-Tm; Tue, 01 Dec 2026 08:03:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNVe-0006kf-Av
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:03:04 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNVa-0001di-3g
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:03:01 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67be4f2f4d4so13690936d50.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:02:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130177; cv=none;
 d=google.com; s=arc-20260327;
 b=RlnC6CUn1A4amWsCLkasl8ljlW64QJDwSJNFBryzzmzinmdkpgDh59GMo4YqPbSyzL
 nxCDnallKmloztcj6p5DzQm5b1JOmD1GD9AgSEPrj2VAXy/Yw7E6Frwkew9+aA/CpoZD
 K2JxOIJHLP39qSTBLMpDD/PrnyuQzHb56uBiCUDfe4+SJyArMaBK2Tz5PNwVuqY5dThX
 ktjukRciVs25AV0NrF+rvHDrcH0litMA0FlFbVBFbON/e68SBW322DUJgmH5b7hUD6hj
 6fmHM28pzkSp3tapt/4aXWB12AnHeDeyOX4k0UE9hsilJ6l3946JW38yLYzBdvQtvXpo
 Y5vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=AomIibUaSsW1ioTvqw+UYeRI5zZWT+O7TzhPGPuFmG8=;
 fh=MdTA/zFAhkhMPHiNU2QtWG9a5VeiYFlUF4qk5+GqLWk=;
 b=Z+PfZZznaEINnmkBVMq6LOcx0Oc7teYb4x5wGPs91ztLuLwvrcsam8G1RcTZyajKOc
 cqIJ3ttnvobz8PBqn4uEqVPfyzTJiTnJfBVbzjDB2kp8Uob3YObB8KYco56o3nWf4X5R
 KDsNlxkjNK3vd8+cESurK2CvVwST6IyIbsTweRAeBCwSD6rUiG2Se25SKzZVzwfr+KKU
 dr3FSCejrBceNckpAyHab3oYhMdPyNkvqyz22iaVzynAN8YL59BtENmbvGMkLI6PrsgP
 PP/2XDAfXd+o+CBA+wDl1Hm+WnmUL2IpaIE43rUbgj2ByXGfRKBGekfDhY2+m9kQ+8i0
 Dssg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130177; x=1796734977; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AomIibUaSsW1ioTvqw+UYeRI5zZWT+O7TzhPGPuFmG8=;
 b=YpnmVRcg3014Q5CcLsCuqlGeNOLp1hfDZKicjeR6r+4M2hn5oRbdQNYqu23VJ6rZ5Z
 N6oOA6Dcr0TPbEdKDsdYDfq3/osVdm5h/Y46AK7UcFIsr9M3C0u3RRJnZe9G1SpkkMHR
 oqHyN6L5wjiMlwDX/RIKjjMWckoc2p2F4WymcYpyQeWtqyFYajcqJM36lpWe4RVdMJKO
 ppRAtwHmsyDd39vUnOgKpVMfZh6w7hmKm38QWaV0ehSpFX5aL5MWGBGKxh/optTBdJqv
 3a8JZzjouEObCxjDcBOzJbNrbgJO65S22hTbF+BjJ1DQ7cGqx/xT2I0oiX53wKP2dyY7
 a5SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130177; x=1796734977;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AomIibUaSsW1ioTvqw+UYeRI5zZWT+O7TzhPGPuFmG8=;
 b=vVLB6FCXxzJsHoDkXdLIiJhvYMncI1UNF5iTH6mRFkPIEgFCNdrb05pPIkV2ghQjRy
 +Hi1lMrRvpXFv7orrG58v45ychMmqnDQIjk6J8jOcjVbxhjG8crN83rPUviQkF6cKPVg
 1rR1QaayaeVVA+JU82+jeeYXKnddIUeELlHymlTjGe/lQv1W592/alAlrQy7FVmNWa9U
 iCifx4lSHekuYCCpLrjgasERtwHjrxRnCSJ2QEZq0JIybQWlPi+WT1/rTyXF+xd9K99j
 Ot2mFhWj0oU6B+m/NJsMIC3l24KVTA0NDU1jivOFFNv0xevkJXVSxrkyVBLBoI+HSK2L
 PGhQ==
X-Gm-Message-State: APuU4Z/3BYZz/U16MZV/+OOuw+0MrGVXensxwPBOa3yo0Z8tlbF7gFF9
 6vdQnBEU75u5fYoKKDVjxw0L9umepr9a8cIQjOqlLtfO100rF3YAd2k/N0ca2ceuVMhadE6cMuK
 1M71YeCfnIQl6pUhwwcyWE5BehhrhYWM=
X-Gm-Gg: AZFdTZccXPUJB28FDE7O+eAOkk0PephmzlVCtaUVp8OYmRtSEGmb2Z4/HNm1HIUQrkZ
 jMT9iM84RGiWYIAeSWBuEykfQt0bt+5anglxCpSrX2le6buCl/jo/iI70nCUetAani25sY354Q8
 oGawmZA0s1u1Xkhriu13E7Y+NoHjQiJFqstc69hWBd77R3jZ1HBIi+eZdLNTi8tfP69KB8XLv/q
 YNrWa9qQhAPRRoOmK4sTgRhs681tJH35mp6tc48KcJ7EZjzgHeeoJ/KI39mgDPdjvmWbJ7iAhej
 I7AcObNx+FFOHbNQLE1Kms1k9JII+WsjV6gHoxKFMHnVL6V2c3hHK2NbX2xjd3RvX/dE8uTqa7Z
 hCtI9zpYSvi7on/tB2EDuMJbBCux9b1ckeDdJvq2Ptxnp6sgNDQeZ0GKqDYhzxFNmA3w=
X-Received: by 2002:a05:690e:b81:b0:67d:a1ab:cc9e with SMTP id
 956f58d0204a3-67df449c2a3mr12432121d50.77.1796130176666; Tue, 01 Dec 2026
 05:02:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
 <20261130-b4-tpm-resettable-v1-1-8222931a1f92@gmail.com>
In-Reply-To: <20261130-b4-tpm-resettable-v1-1-8222931a1f92@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:02:45 +0800
X-Gm-Features: Aa3M54owfu3IakFAIWJTSjiR84VHQQg1JRth71CLz9I-ewiMuxGNyt5Ozd5EC7U
Message-ID: <CAEUhbmXe-zN-hdWUKQOMoaq7k-AuXnRqGNUHmGZY+iokgxj+Eg@mail.gmail.com>
Subject: Re: [PATCH 1/3] hw/tpm/tpm_tis_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Stefan Berger <stefanb@linux.vnet.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12c.google.com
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

On Mon, Nov 30, 2026 at 7:00=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> tpm_tis_i2c_reset_hold().
>
> Also drop the void return statement on tpm_tis_reset().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/tpm/tpm_tis_i2c.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

