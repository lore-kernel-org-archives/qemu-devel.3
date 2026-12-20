Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2282606A333
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 00:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCvpbYLY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf5AX-0008Bf-Ix; Sat, 19 Dec 2026 19:52:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <flamboyant.h.01@gmail.com>)
 id 1xf5AR-0008B3-Hv
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 19:52:51 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <flamboyant.h.01@gmail.com>)
 id 1xf5AP-0002pq-S5
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 19:52:51 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-680c21f000eso2728391d50.2
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 16:52:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797727968; cv=none;
 d=google.com; s=arc-20260327;
 b=OyREVXME6c4z9k2+KkmeODl3VziRfjb2cc89eUkrvIU9F+heVFEaNT6kUlNKDN6n3c
 O55zwPoHBx63S+31uYWj9VMwXjZGjmCsu/91wHYMWrqhuhlw3IiuUWekftn1mdhbmYct
 izkxDY3wCuNZvD9iVLuaD4JD/rvFmiVauWWK5Rv4KD/HUwZvYvp2MzTJVpJUr44F8SQB
 /u+czKFwZfe2d7RKodr4RfWQ1ljcb07R/tVEUmfheG8r8vqnXzJplZHgbfCSaUKG0tP+
 sABuFpf7yGNehanX80cq/Ws7ra5dIXXhVywSnNsUrtey6KUyOdD+BJiNjo2tP4TcNBs+
 98Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=BCmr6DPw/ruBE83VZJTwPFHqLOmrugVbENWc6U0LnKg=;
 fh=wHqaupVu3og6rG33EMHRV5q400B6LGnuEfhxJkTxNj4=;
 b=ANkTQl07TbfooELQIF4mK8izCuvLTtGaDlZIchveoZexBioVZNTrWvziorbbNsv7nD
 vprIQDfTJe/JDmrNg16YwicFl3Pj3wgOwsKDEVYWG9UALel28MqW3kj1ISERKH2zcT4C
 93ux3cpPyrVtGpUq9oVsUD2mhcU7wewPPvFEJoqlrjpJvbHtTusNY5bdCowrBRa3PTu/
 gsATOsmPtU9tCEmZyBMTR25OHOfpVSnb+akTkduJHMSk0CyVTgqpdWSceEM/NJfvFRvo
 kOku6nJyh4Py12XL4nApX8/B6nQjHrDDzgdvEbjH5nPdqwWjAeTsQKbdxVHoCdnggMsG
 RMLw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797727968; x=1798332768; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BCmr6DPw/ruBE83VZJTwPFHqLOmrugVbENWc6U0LnKg=;
 b=mCvpbYLYIf0FAlXbPLt36Ds74ZeXTfzw3qu2E4wNFq89svT0k6vuDUT+cMywQvqyRp
 N+Prkc/pbacd6VHx0bSd/iLvg56gBx3MABFvaksBsTV5J66tlglxELeCGDznTMZUA4yq
 Pv8gloilSCYIWXVCkdWEDlG4ecybjZnfLXs/4seEck+uKVOJk4Uyj4PuHb16NjJO5n/z
 Rbw0XqHbr2WP5lzuSjF26ZhUIdO1Lf9bLB/o6REyq4uhQtOY5LLxV32ZLy0Nyho765Zm
 zjxYOk+iuN3wfgvY14V0qbrqVEtXqxWcHutDZKWOcHZ/VFndEPMgBxK9sJQr01Tf+nTv
 TKJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797727968; x=1798332768;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BCmr6DPw/ruBE83VZJTwPFHqLOmrugVbENWc6U0LnKg=;
 b=pZ0ruT41kDFC2bzItHlQGOAH1fsxJjsi/qKnxjFUyc5PGkhQGTHk64ubIr8w4loNLx
 KoIY7FCLOq69VfCKRfzEmX/n5wErxEbTuNuqm2HJztqH0DdUVAjLdJ7U0PxUFK8wf8zQ
 dDH/fPi1E1HWyi6kZKKwOkrB1c2tBVcT8y8k3ANb5vo5WLx95qC4ovidtaFCatAk1bMZ
 /L2xyZDcF+PyMAv/I1mhCOXcI37ZP9kZUxYrJPla+SKC193bMQ/us4Nv2h2QA8KFwGEm
 HEMMAGY1k3J0BWttyUdcDwMeFm0U2p6ozFM7E4N+OHhIVXH8NlkXn6RSF41JzlYmPu2t
 lYEg==
X-Gm-Message-State: AB4q+uGEBSowkeeRvTeBToLAO7B9LgTtDeJBIhsr7OPFP54OtDK68oJz
 6dJ9TB2XZ9fQ5OXzU2QveXeIPiaPRSocA3BixFijVwtAuw5nWN7Ifc4513NwKTzoVYw33kTX6xb
 bOCe5nxLju/DqfQFlx63uNt3ru3k9M0o=
X-Gm-Gg: AZFdTZdFIoUxjZpJVTN1nTX8gppFIfJ4fK8+yTLJFeOMJN3ttYtFu6Z+dZPhC2yRp5T
 rWCeLFpUfukNAtCnVRFpENQ/UnKkix0G0wiuS/bAkHumLnqtvWLPLDvRS6kfCNfDObbdkVJIKPh
 Y+i9+kocfvaPInu5thyzEUVpbQtCiDBkQoGS6De933xJ8tO+gJO+ftZY1nNf+dEZMnz02wW5Df7
 /YTL2WNOyZNn0tGY4LWyAzZ2hU+mtsxNkB1MExUXXpdDps7lfl5XJCXakhdlSejU+2ykMOy8jOs
 Ic7HlvI43K+IDdAareRLGGJcCXkFmIheL9RfMNxt9JBlZ75wNn9H+FQ71WfbDizey6G7G87caRD
 lFFA9qhyTYFCLqL9KDA4+RaoqhmylGHb8ZZys0YbgwktFOzCOpYw9fODGpA0=
X-Received: by 2002:a05:690e:1202:b0:67c:11c9:2d10 with SMTP id
 956f58d0204a3-681d9e7003emr1189781d50.89.1797727967726; Sat, 19 Dec 2026
 16:52:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260831-t_v4_spi_patch-v4-0-370d416f26b5@gmail.com>
 <40f4821e64b7a9791eea8e0e394ad837817b7a52.camel@alistair23.me>
In-Reply-To: <40f4821e64b7a9791eea8e0e394ad837817b7a52.camel@alistair23.me>
From: Kangjie Huang <flamboyant.h.01@gmail.com>
Date: Sun, 20 Dec 2026 08:52:38 +0800
X-Gm-Features: Aa3M54rd1JW5syxPYEJGDe6dBZbEVTGf3jqYeEXDVEppsRLVZdsUP18SF0kT0R0
Message-ID: <CAAW0U4bZPfXSdxL5RW=pC8XmLgMPnyz3nNM=32WtufCVY1t4YA@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] hw/riscv: Add K230 DWC SSI Standard PIO support
To: Alistair <alistair@alistair23.me>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, 
 Portia Stephens <portias@oss.tenstorrent.com>, Bin Meng <bmeng.cn@gmail.com>, 
 Chao Liu <chao.liu@processmission.com>,
 Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Henrik Grimler <henrik.grimler@axis.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=flamboyant.h.01@gmail.com; helo=mail-yx1-xb129.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi
Alistair <alistair@alistair23.me> =E4=BA=8E2026=E5=B9=B412=E6=9C=8815=E6=97=
=A5=E5=91=A8=E4=BA=8C 11:54=E5=86=99=E9=81=93=EF=BC=9A
>
> Thanks!
>
> Applied to riscv-to-apply.next
>
> Alistair
>
> > ---
> > base-commit: 562bae590f194fb590beb5c65da44fc35ab9f64a
> > change-id: 20260831-t_v4_spi_patch-d674c144222e
> >
> > Best regards,
Thanks all=EF=BC=81

