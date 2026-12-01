Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA732606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BlxQ+7tu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMvy-0002UN-HO; Tue, 01 Dec 2026 07:26:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMvj-0002N8-QH
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:25:57 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMvi-0002EK-FK
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:25:55 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4d07494b0so121713877b3.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 04:25:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127953; cv=none;
 d=google.com; s=arc-20260327;
 b=E9rjmoyZ+tD++VVqecBlkQD3Fm//ed/AgjEgHXKxIoe0Rh7s24hHfpedsIxv2llyVm
 xF8vmNbS78brqJaa+lx37/hHTCQb31XpUewLjggaYFf38BeDXoOkVCAj3o7BltYkd+AG
 x3yUrS5EHZKsfC5dkvC0GNp9lrSeCJ81qJ4G40o3lw73ECrIsRDSZXQlWXZZip1RvecO
 QegT5IXXZvxjOtaDcHOAgaUYla+6sFgCZfeyq3itH+NLziYrtiEoesSDrao+0Dh1v8lo
 vS/tfe7slbuNqAvTIDq17TL9Ex9bh4kjZFj/KHGXMIPSoBBW4FhQRuXccn4mnP9T5qv9
 cx7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1uAoZZnhkJIF4yix19KaG+6KilEV/zvFpfiHbCq7DPE=;
 fh=o10I5MwrgSWx7GvmOxhgPYkkm1Vfic7kS6qM2KgXJko=;
 b=WF0F35CuTJZGRqruWCTQ9pyOsqT2F3bAYeFZe5M4lAEwA1kqVCBaIQqbS8PN+KPlgs
 SKCeIrSJH2QSBckHeNO0wQSP8Eqv15z3nec4eBQqT+REthMzVqybX2Pb13NqKJ05qxiF
 +GYsN/VMVpcEydNPnrB9etlHopycWyoFs9nrGSnD8WEyRfbIudQ95DEutgXJjre6w7Gb
 PBQ/a4ZVdbFvrPmRgwwHmSlMF+Boau+lV/jQr5xZ3E2QHuDnW4RuuMJdfJ720p6LDh/W
 4j4EjnVuu95jT5OOJmabhh4BrC7zR6o6EylTmf8VpO4MWURIEwpgTLsF4YFeKwgKoKwB
 ewcQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796127953; x=1796732753; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1uAoZZnhkJIF4yix19KaG+6KilEV/zvFpfiHbCq7DPE=;
 b=BlxQ+7tuIv5dnIVOzohNSyJxVL3c75RFyW7Qtr06V6lvCIN3ju9AZ5Omusjg7ZU3wJ
 Jb/+sgLzrujSjGXJr+8s2rI+DnyrQGSEEIxHKPUt8UKWX3EVMWq0wam3HAQhtKc3aOn7
 ih6rYU0c4/9hxs4D9AZETwiNbWxdadHexkVaIAfgr5AjZE7DG02PtL5GjhLtf2s94rSk
 ib/7hYp+p6AU/v+dlKxn9YmxhfYgN/o+HTM+dojilYcxF1/TcMQQfZayHXDHVmEMwwy5
 zpm9hL3vYLVPr4skWxmInyyTb1X99/Agsti0xaOgs8bjktUh5MHp8ejo44aukekDVFrH
 FpQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796127953; x=1796732753;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1uAoZZnhkJIF4yix19KaG+6KilEV/zvFpfiHbCq7DPE=;
 b=Njb2sQmUUWx4MBsVpDz2gx4S9Cnmtl1hpgkWFGDUTzcsLx5m6Jg6bHdvDCylc5qoWZ
 uZsOMH4LE8LyqIb/830vlafAtIz83qIfJfbebvGbaOpf0hF7eco+bV/cnv/F6v9L1yHP
 d9+zcxzXexm99Zw90uXvkPrHRDqky1KlZGwv5lLe+D1eq8zd6IFttmL6V98AQMcz/MmQ
 FWwAJKQlmwL4nqNPt3jwPV/3Ga3F7WJNvuBaH7V/V3b1RVt1D8RCw5vqvLP7JFvZ27po
 WvfvzYmRl8cv/iArJzUC5XXhZqEIL+0ElMiw2LSHcayShOhrbXpSySHYZfJR//T6U21v
 0KGQ==
X-Gm-Message-State: APuU4Z9XCAXN/YLYf5LezWUIiaZR9ZWg6RGdT7LomFF8TpxC/KiZsw9l
 x9HIP0HQv3YGHYMV1Ttl2NcJAWDH9/sDB0WuNRDPQghwGO18a8QvBolb78UlsYtFj7Rq+sUxt7G
 zYxb4b3qjOHAcMeSC9lktQ7PbNwE0KNN+GP8KnO9erw==
X-Gm-Gg: AZFdTZfFXgn+g3eLgozF8eBOMsokc//MpUi5N1fDSjP2x7Fh0c+n9UFY7qP3vD/wJJv
 fIDscMQjCQsblZyduUfNHqg1dYMKP4eqIDtUexnemq1CaPY71rwiUxfOJZubOMdudNXeFklBOc8
 OrOxAimoV0xHYWbkQkkucNoiXROGD6r/hgcftGdk4KgvB7AYF6l28eGBb8P+cKyD7qJ3fQht9BT
 XuZ5UUtaqGKK3tTqhdkPNNvEmW782HFCSeSQEDkBiGWavDG2sSqdobL/VMf/mIArbE94J1vc4pe
 +zaySkG+WXZN8uUEKTthGvjVB0PrGKiAOmh0LjtzEQ2L2ovq/4CgAxIk12xzKrbPaqk2ssCAzob
 Bj0kVpexpeTVJYgOlXiyCGyXR3w0ckaWC58WNp3dwYSzphzUzE3htGTGai0E/4GQ5B8Z0u3zDOX
 jaMaLfxULZSh4hZ8Cu
X-Received: by 2002:a05:690e:150f:b0:67d:b4d7:6344 with SMTP id
 956f58d0204a3-67df443315cmr11999254d50.20.1796127953270; Tue, 01 Dec 2026
 04:25:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
 <20261130-ppc-resettable-v1-5-dc9f7fe881e4@gmail.com>
In-Reply-To: <20261130-ppc-resettable-v1-5-dc9f7fe881e4@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 20:25:42 +0800
X-Gm-Features: Aa3M54pgSFBnq9yh59k7c04NY2I4IMtsULx0l0vqZ0NB2pPAmNlkaIPiI-wzX0c
Message-ID: <CAEUhbmUdQsNJZiAEZ3dDVxqn_m95iudU+JtLCnHFuXboDEDmdw@mail.gmail.com>
Subject: Re: [PATCH 5/8] hw/ppc/spapr_cpu_core: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Amit Machhiwal <amachhiw@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1136.google.com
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

On Mon, Nov 30, 2026 at 2:12=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_CPU_CORE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ppc/spapr_cpu_core.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

