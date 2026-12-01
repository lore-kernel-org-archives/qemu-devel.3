Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01C4606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uw3fEpL4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYFEe-0005os-2r; Mon, 30 Nov 2026 23:12:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFEZ-0005kb-73
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:12:52 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFEU-0004cJ-Af
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:12:48 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-679a2b5fe87so10241546d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:12:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796098365; cv=none;
 d=google.com; s=arc-20260327;
 b=IeBh5xLcNATGg8GgZO7bgsrvxsXIw0+qBl93+DDITL3gV/cAhR4AGiAskCt9DuTOyx
 +8mHA3LCsM+ZWVcZbC+U4zmUKUo4PlYdsLsWoMpFSh8ljv/WCndieZLP7bRvFrOBBQqn
 fy40lDfDPbZuQZSCPfKoDMStp65bnTdfXvfmfYQmtUgWR26aeUV1TVFGQ/rPuLarVIga
 /v1AbxFzg+bDZtP8wdJ4nw/icEfzVkPHzwV8/mZoBrK3SPtbozaSaH3UMtFyirogKYrj
 5TLrdNYxMLQ+XzgZ8z66/b2FgZv6IjMnkkD/eMKKa7V0sLd9Ri3hi9Tw4Uj7o1pKk0QA
 3AeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hKLT5bXKPwywTjf5Yr0ZHupANcrYp0Nk8y51x6yVMCs=;
 fh=35kIKQrXWgmCWdQfnj/oFiCVSORbAs1wgvDjRKekzR4=;
 b=sqW7Skr9unYkesGiaUJWSlNsMQQhZ6Wvbrv2ZH5YTqbgZ6qWXPv8jReTjbxTcoX/5Q
 Laz1TdHuUi5z6/1yPbpnsyNrk0MjgEpZ9jgARZ+umP2g+mmrSEBMcwoBCH7fZtUtXWJY
 l6wPbSgP0u8Pjn03muiA/IcEomHi7VdPK5b4T1KSPaH5yndrhSN3as0d3Ayk8dTGrMvn
 n4w3JiiXyP8Qyz10U2v1nbS6lQ1QqYpVOSoAWaQ8nP1tqK1+3yYPWJFd2zBvIF4t0K4q
 mv4dDlqfMeMU0wW9E7Ex1JOgNVegpGTO4QXsFyezVGJELqeR8fMs7Jah69nONQK1qsv/
 N8aw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796098365; x=1796703165; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hKLT5bXKPwywTjf5Yr0ZHupANcrYp0Nk8y51x6yVMCs=;
 b=Uw3fEpL48wPwudrfw4bQy4er7qMCEvZ5F9qriGqiIXczDI4nKKInm6/ZemHsyI3/oS
 1hhylzKCjkeZVahduNlyLOTdkdKojDE+HFsRjpv/C10CfDp66A4VXlWrdPkyaVxPf0yV
 w3XK28dU+41dVLlZkMj2MPWU3SmDUCa1WJsqauslE2NTMHjoWmmqxM9iIEB5YKoStY0R
 4A5V1N8dXeYCIxkem/ZnDX2jPShLadsXMGdylZZVHUrtMzwtwBIQ/NiicbL57gW3wuZS
 7XizNZyS+S95TcCfGbouHtvLkG+nBl4UD/+J1N9HQcg7KLTf+Qvs/ReCZEy0CqFUMNjB
 OlEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796098365; x=1796703165;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hKLT5bXKPwywTjf5Yr0ZHupANcrYp0Nk8y51x6yVMCs=;
 b=CtRfHnx20RIeTH7kkjqcKkdzI1bZwhKMbQeBHnldZq5dBJdTNapRI27M4Pd3owB+9d
 C8LD7nOHywNgkzr0bawLhSDOjheEqsj6Y0iB7AbJ9pEOMyjolO1+zz40Sjf8b/J0pNJL
 iJ5F50LGnboEIioFQo2BNQuPrBS5AzAe97hcQKCGPh8mcfc4NF9rELJ760EK6pkuvQ0x
 nfzpU8KIFj9onrO/sxc28Fru1IFJbVLA7MOqfrmlu1tEJCmSInD0MF8JIunnzRI5Mazz
 cGdW5+0oaeIPzUizTLnJr6rdLh9dFyVo0emoZctQFkxtFRXxivTQUwxmpyLVB4C+Jv9N
 sLgg==
X-Gm-Message-State: APuU4Z/J5CVuvNbg4VrcLqyZTNIRwjtUZgJ0TS3VLXqTsHKU9zSKyw2w
 3meZEGTieJ5ZWeifun+XkZ9/EMhbDx8boB4y+6IU374KNqnS2qBbvsIViZT0hIxefq1rlwXLWyO
 Ivic62bTiXciWehYnbTrBOEhgrH6j+I0=
X-Gm-Gg: AZFdTZf9bl7WQZjvUPZzVMjor+S2E84cV+9a7j6q+C6YMGHp94P2pZoHaPz0eGKHblS
 41CDqHSsFCT3VuNhhtASCMlpUD9KbDAO35dklydeciffLwz0b5tU0nY4d7sNosMQn9G1PJZz+rZ
 gFHf/NcNcSiR8kDWdGxd2czU5YYOrUfeQu2i1G4H24SAfEEBWmzVa7ft2DH6ukkD6hVZEJeiulF
 Trxpo6QWqgKuiYvK9hrrXMAiX3r2cN+3IUxyREbqUxG1RsDP+6QTwpw3qF71VocKo57/VGumi0B
 fF26/OvrBLeHp10qfSnwTSfncjmNqTiPi/Lyn79TAGate2gOOiWWbgZdei4i4C4m3cUh2twrEEk
 rGQQoCjrH3yg046K+10eyxvSXm2cmbNUM2o3SZzx4VctwpVQYuq+00aA6JNEOXPIvzqM=
X-Received: by 2002:a05:690e:4007:b0:679:c803:98d1 with SMTP id
 956f58d0204a3-67df452b36cmr13269786d50.152.1796098364747; Mon, 30 Nov 2026
 20:12:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-vfio-resettable-v1-0-e98306f1a06a@gmail.com>
 <20261130-vfio-resettable-v1-2-e98306f1a06a@gmail.com>
In-Reply-To: <20261130-vfio-resettable-v1-2-e98306f1a06a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 12:12:34 +0800
X-Gm-Features: Aa3M54pT-f7fwTYWIng0GLNRBmUd82T6XpQrBAwtOjcwBZKXkXSiQobVGhkQcq8
Message-ID: <CAEUhbmW+S2RqtfiT9BVxQE2pErvWL+DUrC_HH5okOu05ovjW3Q@mail.gmail.com>
Subject: Re: [PATCH 2/3] hw/vfio/ccw: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Alex Williamson <alex@shazbot.org>, 
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, 
 Tony Krowiak <akrowiak@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, Cornelia Huck <cohuck@redhat.com>, 
 Eric Farman <farman@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>,
 qemu-s390x@nongnu.org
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

On Mon, Nov 30, 2026 at 10:41=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_S390_CCW does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/vfio/ccw.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

