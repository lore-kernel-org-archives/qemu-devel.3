Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DED606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IcZv1zL7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMwE-00039z-FX; Tue, 01 Dec 2026 07:26:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMwC-0002zF-7E
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:26:24 -0500
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMwA-0002FS-3c
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:26:23 -0500
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b4ea3c5afaso81331217b3.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 04:26:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127980; cv=none;
 d=google.com; s=arc-20260327;
 b=NNPypkRDfR75u5BTKHO3YkkgPJejUNAjbIv+BFqLBwS/IxEM4SWlSPcOHWpgS1WK9U
 Jl1PtdgMgoz9LDBBA1Uv3DS1S8iFWhwJpHhYdR3fy+9gotbX5ckVyuocvIc5itaEBtYT
 j6mWFPQjqa2x30vYaJwB8yHxcYdEBAuLET9bq2up7nKWBoUlgEZDPruspHIXRcIAsjvB
 Amjy+4WjufysMJkRzW4GmPy0L1s3VFNneGu+w9EKU8HcW5TJGT4HQ/JDQWaD2k76G5lj
 WDKlG8UJys7iXvDkrAA7w0H7wTgGsdTfy/GbCSD3Sd49QAd1i4n1+/NT2fA2sMBO+Qnl
 EGkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=APqjMVqRacEk+vnu4ae7kljBlvYSluh3ekf0OcfiVRM=;
 fh=o10I5MwrgSWx7GvmOxhgPYkkm1Vfic7kS6qM2KgXJko=;
 b=lAtktdZUqsHEjV/Mm8i7D7zkeY3zSp661J0+Dc/RXBeE2l0rnjVK3A8fCVgrKESclD
 QfjNtqjMH9qqEfs2KrHt7W5TuQ7E95xze2d1bo+CGMLNa9JLUBxwVv3khkVE5/HoCZY7
 Kn8Da0Ni6aZ7HUpFZRGVgttN57kZDTnvhglgSpE+xAdRN2QH/nCa/sbR5aZUx+amUfFw
 AslB7hkTtUza1MwQU7EnUuF385xIm1d50PQzQ0Se3xDPEHArlMQ4skujDZdKUphaVyOm
 nP5Cu4DUb4MA+ln4tPmIZVOn1x9KyJSuyd7+yGdzubsX2LSBv022Dgj2FpOWHWKMvFws
 6rTA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796127980; x=1796732780; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=APqjMVqRacEk+vnu4ae7kljBlvYSluh3ekf0OcfiVRM=;
 b=IcZv1zL7KPfcAIwGaBxTCDIeevo4i7SzKrKkAdwEYX03FV5s35si7Iql74tW8NHOnk
 xN3jjmOf6Pt+5e5XXeb+ST+WRU6FfEn1ashIBfySxaZKlptdnfZlsXjaX8TTBb9WzqSb
 X4iSGOEe+e2+pzEnXzaHRHglJK2pGhUkdKBxGG0943KhkMGjtsCkcr5GPaJZWfIoNacx
 Bd4oi4sPihwvoBzLUxoZpDE6A9C2PDhp/JgbIcRPOLM/x/tnfueJQj2T1fLzf3Rh5RFq
 2Q2/FLWMQa6gyDgUACA6VzcDZDNBJo5yywCirXdz60HMkKlkedRTNupAfimbolGlKy4L
 /ojA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796127980; x=1796732780;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=APqjMVqRacEk+vnu4ae7kljBlvYSluh3ekf0OcfiVRM=;
 b=XkJIH/h6a8bGBpCg7UM0vi3aucF3yeIwnbhu98p350W2zU5suPFuIQMggZK9nrbrkp
 lLtIY5eT8qYVsKih+my04ygmEieGcECPzlJnAutrVTzfWMk2LdMOviA2i4CObi/H5lok
 sPWrAtVQKCSF6n3g1CaznbS2Gdngh8wRSLHxX1jMTkTwJP/NSJo470RRmoP3Ss2SXpKW
 xDDskohaagBDYYpIYXpxPxWgE1vfFsNTbMOvQQPmIl1aVPtiqFkrKk98nztjdtYCOPGZ
 R4pdg/3au5f7zj+4Fpkw7gFQnA/p6liwAmDMGG0SOHjEowjRaim8r7DzolewCyvYxi+4
 ar1Q==
X-Gm-Message-State: APuU4Z+4UlOEfCEX7qU/r8xBKa3S9sP0Q7JzuNTwglO4/cJsI3Pml2/n
 GTYrhvMuvV/tc2m6a6JvOhMyhC1fl61llv6nchVLm9IQyLPewLsHXhWXS90YZlZqz1AWzYXqzpv
 OeB/V46jpFnf/bGY3hHfyWSP3RSnS7aY=
X-Gm-Gg: AZFdTZf7NlTJJZCb+D7vgUKLB/tqsCko633vve8cfJyQoG5QJ983GGKUxpx1i/W/r0X
 yscCsX83aho4RMuD9qNtl7+lUquIx31zUFRnNgpNgKZvEkhvwz/ci0NKl+nuN4U5GjLkCW2dm2O
 xTNYVzVW7fwJzfCXFl/LA+qr29cc5lj4/v/BTrRmosj9U5MmnkrApnjNgFo37EDaK9hiOXzUJcU
 s4TObeZeaY/KFvzDpJ1dUSqQh2XuqYfpFIZqIf+RPgNB5hy6/IlBpYoHelAb1wmMDrKZFe9FlmV
 Jh7znCo6ieyXzZ0/DetdeSdl4EgY/pyqOHBXwDsYIk2TPMZs7OpFHZOlMdrG2+//spvp7oVlaev
 iUisNRpccCoIZO67YWQmxvMQjc4ROwyN/QAaSAoi1fGnpHpeY1W1wZyHi7G/KZaxF+5NCWCM=
X-Received: by 2002:a05:690c:9b06:b0:8b4:c2c4:1422 with SMTP id
 00721157ae682-8b5204d7d9cmr145920357b3.70.1796127980469; Tue, 01 Dec 2026
 04:26:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
 <20261130-ppc-resettable-v1-6-dc9f7fe881e4@gmail.com>
In-Reply-To: <20261130-ppc-resettable-v1-6-dc9f7fe881e4@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 20:26:10 +0800
X-Gm-Features: Aa3M54oRBvDQNyimSkrkBFy_8lSB9UUapTEqM8Nlw83djb5l1XfwYZVsUYSk8_U
Message-ID: <CAEUhbmUv1EOTHwfAvNQ2BhfN31ngA6z=ZunrY_faWjYpkj2-Jg@mail.gmail.com>
Subject: Re: [PATCH 6/8] hw/ppc/spapr_iommu: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Amit Machhiwal <amachhiw@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1130.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ppc/spapr_iommu.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

