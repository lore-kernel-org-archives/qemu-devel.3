Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C6F606A6AD
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0xcLacR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHf7-0001tF-Vd; Tue, 01 Dec 2026 01:48:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHf3-0001pw-Mq
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:48:21 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHf2-0007qs-3S
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:48:21 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67c24619b19so910832d50.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:48:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107699; cv=none;
 d=google.com; s=arc-20260327;
 b=SjWzzXKtF7KyO41yCCzlaZpRABALHwkanAFX0rB2IcsTs0MKixag6yw+ohbM294dLE
 nrxtv+EfL7dcTfsvUudY1c8+isuN6H3EB7bLMbe1lgO9t1dmqfYXtHFYAZdJ0cnFvYMR
 ruS0tkyY3MCBpEeUxUkSW2F9Yl/mrsr7Jrx5idBTRVm6trnaQL9Ts+Oj+c7Eciiy+con
 cVlc+gwstim19YPPr9QdjRdJ3NBzpcJASbsOA7nNZPbiCDNe42r+Devuaj9s9YlTH1rI
 66qqr5WhiY0Vdt+jc1pZu/9oldpLznrDmmMehLGW+YKvEUkjR0vrjwAoO9w2+TJBjpIB
 A6WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=rXmoO+8yLNRBVVkPcD+0e/G/hcRTEhxwevWp61SvpIw=;
 fh=qFRJImwOvcUy47w/xZa0bVMPmwnSToieZom3O1I5Dtk=;
 b=SjoKdw8hKYp9M9Yaop9jxMVhlZK0tK4KF1DOouNDmDCZ5Q22UKuCHrLfTQjWNJXKUi
 hq5F8NQhxhG7Zcv8egc8dYD6/fjtsSTso3z2TJQPmEVYDJWFYwnh5O65Lhb/J7w+5KUp
 khzz5TlCwJIHxpMebK3XeTc+EiQB7bb5coqCJ2iHVBNQqVXC3U3OAR7Bq6ZHcrKMCwGG
 BBUV8b6fqNIjEYJVXrq4cja8Fm/T+zBc/wtCvrBb65QKBjMmgpr3iKhcfa/58/OakIbu
 L1lSAS9gsa5nTQahpjDI/zvAhXdhlYxp0AhKau+qvbVxFSas+jQuVlktE+qeyRJ+eyo0
 mUOQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107699; x=1796712499; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rXmoO+8yLNRBVVkPcD+0e/G/hcRTEhxwevWp61SvpIw=;
 b=C0xcLacRm1B26Taj2e9mrbnDCR1UJ1BpxZm0gS/7RnMU5TZL8G25rTZcM/r/2StQWe
 srh6Nmud1LEaTqCNOFKn3wASruIazeQBxV0UtJ2OdA8BrAB0HZJCkd3FQTl4vLS4oWOv
 7X0h09/DxKHqgEIsQIf9oRpXVTsZdaA55LzD8mjOIsIPAvV8RPQfZ2DGqtFm0FvCUm1k
 x8z8dnol7dCCoHo3ASc3muvXvG/dSnvrk7bf6cdQPf0oBt/fPsBZ15SMtd0FXLWlc8Pg
 3vGDEeSFCZu/ZK5O1AQDCrrD9a7X0rL5TJlXKY46cvko1wErH4NLWAPCNq+6oO4Umv6K
 LJ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107699; x=1796712499;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rXmoO+8yLNRBVVkPcD+0e/G/hcRTEhxwevWp61SvpIw=;
 b=2nu2gLUik9+yND98OKr+4EoJxb6vmSvv0IpeA5eLMpqVbEmIVWuA+TBj3Dyn4Z64mG
 sVcfNbB5K2M15vbC107DlElEPAtEHBxfKkLqRi4zj51R6QUHXAEnZ4eA0BrcuunKNy2d
 sG9O1YbUHxOtc9yzT7m6ReSZ6e6bm418iX5MiI6dZoVybBXRCL+VQOzKffuM8wDm2FHr
 haw3AsT7BXyG4b5itS/VymCWpE8cziLk8N7dwc/IsAOha+sicsfW34cKtUh0/a/fnkJg
 F8Y39gZ0ZxQ3iOVAdK3vb20NNPsvtapP4ThHNHMROZRslf1RO7blB9BF+2S0YOg/BaEw
 rd+Q==
X-Gm-Message-State: APuU4Z9YV7dgGL4f5CnQOX61i5Ed/KamsfpgmvE7xErpHaAheRWUCrmP
 tkrGBOYz21F+27Y3g37+A8RSJwkOKzKU3hhPcJMh1jO/pITXuxznQAcH8PkFMfFVa6R1rwAMFFD
 +UA1K/xdkxk0RtMCtciySVqtNISzhkA93kFeHOmgYFQ==
X-Gm-Gg: AZFdTZfdvocXzysKEU6q+8qvP4s3XvlJiVtthrDj5T9YCAzz35vcI45EG2xoy+mx3+i
 0PAmW8ZMj/pGO80Xuu3VQkyP49/EIdXySH7PH8cLauhmvGMJq5H2QC/tckvM+6Ru0tMfOJPhuhY
 vh900fVw0dOz9Z7bXKqLUHtKtmRi+sQfLDQh8bGdxNuxgHlSnmnBDx8NYxE/iBD5eq+RXweY9aO
 X/0Fha3lVI7iEXX8iockZQn4v+s5XzHBDuzgIE5i75LbLKLFWDIxFLGFzQc8nN1UdihHLz/3cnv
 lapYm6xLkHCYdej3WEriXGz6doCktB+Z092/7nX5hNMtbmeOCGFCt7Gp16+u817UGWp4twD9wBs
 nF8K52A1ZK3gS9Fx0ipBScct3CQvJ8P/oGo9MI77VJMbN+axv+rH9DNmpmIqIIOhOfRr0krk=
X-Received: by 2002:a05:690e:480a:b0:67d:b197:82eb with SMTP id
 956f58d0204a3-67df44916c1mr11236289d50.70.1796107699042; Mon, 30 Nov 2026
 22:48:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
 <20261130-audio-resettable-v1-7-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-7-8c05d5953617@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:48:05 +0800
X-Gm-Features: Aa3M54o7F5w2l9jakAVOnp3W6ReJxCfCRyQ71R4b0vr6Yd7M-viLLwoIdU30Ptg
Message-ID: <CAEUhbmWSPOiqy5_4jPG_ELgk0j078qZ=g2ksh2+kiDmZY1wf7w@mail.gmail.com>
Subject: Re: [PATCH 7/8] hw/audio/cs4231a: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Gerd Hoffmann <kraxel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb133.google.com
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

On Mon, Nov 30, 2026 at 11:49=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_ISA_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/audio/cs4231a.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

