Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B95606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HjdeAxrM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNbt-0005X7-8Y; Tue, 01 Dec 2026 08:09:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNbr-0005Wn-HQ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:09:27 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNbq-0003Bz-6l
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:09:27 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-675617e81f9so13684055d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:09:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130565; cv=none;
 d=google.com; s=arc-20260327;
 b=HThetoikaC+ugFE2XgDJ96An9QydmzDbfk3Su1DocdH8CyJ85hch2gIXb156J3NH/K
 pIQNs0VVLyW8lw8LE92+IdgsKEjbBzl9iMHmCcWZOBH33juR/1AUKwRdRvXrTYQK7LZP
 xDn9BFUuKamv1gKR7gOUGIQHmsE9btZNxoNMWAiGk+jrIU4qST8vNo/uuIw8nK2kd9kd
 PfoVCz7fxiTBltZYxDd2qsTnXlRnUl5GeVPkX0xs8eooKQgECQDSY61uVG5dOoJukuTi
 BzeNggxHv+X+t+1hexteTgOKPtw4wa61jSD44u7LYssJvWjoEAC6w5WYgbTCaPGN37Cx
 /Nug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Lv0uB6CVwpiSRQ8/J7CZycZ/HHfqkKhj7ckMU4bl6FE=;
 fh=q217hdQA5EougQ2QQeQqaZMYsRSDdYyGrzoz06BtFGk=;
 b=XjtR0PT4z53qPNDA+Nw525uURQ3uK53GtYcPL5KeSk2rh9JB6kZx1Yk1pnurac3s3O
 Wj8c24euvxtUkMPYEF3D+psXnQ7EYQT98LDfuiN6gvgf6g/+1JJgIHPJAQl9lQUyHMYK
 AChJH5ZVyzsJeezfoQN+sLuyD14siTHZ1OSDvktLXGwgDrJg3cnM7fjrbMhCYPiXf8CO
 GYZSuxssF83LI6KcouYWXvybtXDlC4w8iUq6M3CflIKBSd7sTGxgKfPb0jas0gU17kyw
 Q/gheVrfwiIihTplPCo0Id00XAYRLMANmtVfu0A2lNd46RWgrD3F8s6akByF9H8Jkv5T
 6IJw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130565; x=1796735365; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Lv0uB6CVwpiSRQ8/J7CZycZ/HHfqkKhj7ckMU4bl6FE=;
 b=HjdeAxrMM5kjnvorIOhcAhZ5TZbuhgY8hd0qihhRgfQVK0xWxIpCJNxNIfhMwwWE9v
 R7CF9yG5DpdMqu/aB/Kiu1aRRuX+rXhBzYxqoXvZSvMAqLkGjmzK5cQZSWBb7JDDpL4E
 xu5MW2gh78D1IMI30YsjpkLuJt30AVXw+1rRd5cyHj+r5HK2/s+55fitbk0eQYtfIPfI
 DCPrFH2x30ROqEreTdpQD/vR+022BSnYQqZsCkvhTg9t/RoXt0+aB7B/I0Y1lXGYJzc4
 BrYw9nxvSHoS59FC/o0tR0nF2z3pKbEgxF399WEIe32fMZFmy7wqnlWaNGjPZ01a/rDM
 lvlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130565; x=1796735365;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Lv0uB6CVwpiSRQ8/J7CZycZ/HHfqkKhj7ckMU4bl6FE=;
 b=HBDMz2wo8EhbkgSGvwLjOm9lRBZX73xaTrbF+7gN6HtlE3R0y1dHB/4x88oKR9Wiun
 fyNx1+qQEXnnhoB4KGYRCCIYwIU5e9oZIzbSq3JaJBegOo4X9pvwRWJqoisnGXQBEWad
 xlT8RerfVWrgFFaHcz1dePkd6OG2vY0XjGhnD7ijDmRTiBAJseK4UPf8y0uf6i6aTfux
 eC0Qxlx4iNXw4r2byXPTHssrUlNpGebZkbHs6AfKbAXz3YPi0CB5GLiA/gnMfKX9o8nX
 PmMFKIkhbsJVktf21CjFS8LxvML4Lkja6eRDwTUK46ygdf/ljE6JmKNXHk8wqg4Xgcfd
 xUmQ==
X-Gm-Message-State: APuU4Z970vvovaIhCD/Ub/Fax2aSYNgSMpidhH0dOrx1bOwZM1xYhAe2
 kRCqddZ266RGKDVnALY41uNgDbxyI8lTy3meaX6npjELGhib6sbAVy409sNgOciBdJh6dj4sQB6
 aYogbGNTi4paZ3SjDqEAOg4uHrvSQ4TY=
X-Gm-Gg: AZFdTZd4cPiWxgINLsfV0ZdjpmUOWRNlRgiF9Ai8j6ULQ0wNiqL8LJMp33woM1Q3yJd
 BM6uiz7snSviyVtfN0l7bFfB3xqVdy2ZyJqDvEXnpZp16O7LN9vlgnoHslbr/6nrN0yXtX1vIRR
 SF0qFLY/CSDuX3b22R3Ky8V3piJMGHg/ddbRE9X68nRBkT5+KCx+yQWc6j15zX1wsrXX0G4mM9f
 gp/p6PCkj5XanyAqYqu+Ub0EaNa8IdIc4VTa0z9gfIiU/cw//FICsaQYyYfFeCWheBn9K9ex63H
 TOKgnpfO9uyamd8AvmEfo8xjpKnA9BFY0ketJzslBg18V97p7MLyxuHtHEzBrlgJV645TU29eRX
 VS4eE0JoPWN4z9RQqhALo1o/oOP/sm+NkxQWFXvjtR47iSwCcpzHO15W58epNy9k8uTY=
X-Received: by 2002:a05:690e:168a:b0:67d:994d:391a with SMTP id
 956f58d0204a3-67df448b439mr17661927d50.95.1796130565187; Tue, 01 Dec 2026
 05:09:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-fsi-resettable-v1-0-199ff0ffb3d9@gmail.com>
 <20261130-fsi-resettable-v1-1-199ff0ffb3d9@gmail.com>
In-Reply-To: <20261130-fsi-resettable-v1-1-199ff0ffb3d9@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:09:14 +0800
X-Gm-Features: Aa3M54qgc_14FfT_2P5MWOefxsmUYb8aqiPs8t4VNUhgkoaaLQ5HguSkdFzSR5c
Message-ID: <CAEUhbmXdRf5uyM6jDuBrC2+Q0hNVG17u-_A-sSRUyeN8ZwbPMA@mail.gmail.com>
Subject: Re: [PATCH 1/3] hw/fsi/fsi-master: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Ninad Palsule <ninad@linux.ibm.com>, 
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb135.google.com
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

On Mon, Nov 30, 2026 at 7:30=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> fsi_master_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/fsi/fsi-master.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

