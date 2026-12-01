Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD20606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtgBmo4J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYP7K-00008s-67; Tue, 01 Dec 2026 09:46:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYP77-00008I-GT
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:45:52 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYP74-0005sx-Lo
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:45:47 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-679aeeddc6bso11730872d50.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:45:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136345; cv=none;
 d=google.com; s=arc-20260327;
 b=rsKdgxYQ7iosXyTtIX3SMOTb1BMGWTErj1cmP44/fs2sp7aPwqXgAue8ZCulcN2GQ4
 3AuXUmoRtAKV+CgRAya7DWcz2A8rXFKZp9wO9ZpEr4PoS8l24IScwO/iDiBHZOfo0Siy
 GF64RZcKnpMd2WYWxy73oZ5XwaVcV0Cdq5rdAoOaTrSfpZhoFuJgBzh0LSsyS9dZKzRg
 uMUn8ZWeTcbuih4OlercW+CL1R8rRYHu0qk1/1ai5mynr5CXAJLhaCnXCsVSu64bEKuA
 iK/QafJKvWiXFMEP2mHsmOY21oYOl6dK27dy3pDYjKYYgWzYyJr4rAv1A0MEAqJ0kZHy
 /wsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=sDSHuZLGUIo2Dg3GSSrgC7lIdzTtWvzbj5PMh1l3dCk=;
 fh=8apTfz6MKQH589c4b814jLpeqWYeb0HAa3dPU1WgWSE=;
 b=RMGE/5EG6/+JlC1Vilub1TTev3rLWEVB7eBDfeY/FfEw3xwH7fZVcIe6wV0LN6Chqf
 d15efE/QC74lnKeFhGevaq6TK/TcfPWo4gMi1BaIAE3Bpfs0skIVXYlKzj0NIpYcTzIp
 qcihXJTcza/S7cSxDW0yZUuUKvdnzoBIdA0fbPRaU5I1O2bnoK8LLKHivffjWmG4UXPm
 3r1faxyoTOZB7uYHi2d/V1pQytAuJEQ7c16QLSS7RKK5hATLk8Hu/Vtup2F2gaLFvQjb
 ZYJgogcAF/ycQRR7Jq8zUNzlGmyk/vcNzaegw4jk5mSL/6qWjomH8UGBJwMj6KMnGO1G
 dtEA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136345; x=1796741145; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sDSHuZLGUIo2Dg3GSSrgC7lIdzTtWvzbj5PMh1l3dCk=;
 b=FtgBmo4Jkmmf4IoMujYKG0vLptTomKrUDqkIDonhrST/ilpfPxuS/OgYDz7I8SRgYs
 /RwSFJ6d+bgMBb/S/Ptu8X7NyvG8JfEFspvWLJD5git9HkpqTzynoxy01yhqpkzIAonu
 xJmsWbQ5N5jfG7Liho3Wq3fZgk6eE2qjbCT9NamtsTcDmYKInDcmetijAS0PAUr/PUtV
 AY4OmN8phmjaZEUqOI/yX/ADXneXEWI0F9yAM8er19ToS3UD+O3w2UDFzlxpA8cpKlwE
 3obm2wtRxZjw1SdfDB1+FeftMEwrNgk60V8WPHbQFpg/wMQHJiZ6NY6BPHJOcJzNrZEY
 qVOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136345; x=1796741145;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sDSHuZLGUIo2Dg3GSSrgC7lIdzTtWvzbj5PMh1l3dCk=;
 b=V5WqPt+r5yoLL8Hk8PVHA8cSyH9Yd4OZVFNqagkE2QSEEe1pGkGRJ6sRrFO/YLTv5i
 0qLAl7GvqSzygvRHOvmfKx3c+NakpHEI2a4pM71ka0zrWFU7851dIL5zXoaB8plJo3B6
 Cu1Ri1YX4LSqYrkbworDODgdgiQSmfqB4m3jyezXGjx+WM3CHGPQYmR0hOuGoACg6xrd
 QFyYk/P1vhTPbGD0Y/3Goz72oYXbnwVizKjiG8kJebgxICMrKoufF5WZ88wHct1ZGY4Q
 LhbRgKcIalq74HVJYH1FnYxY5IoXVSWGHChmzppnS4IjxRNKot2Ewy7PkoiIWHC2P8SP
 54/g==
X-Gm-Message-State: APuU4Z/X1WOLXLI4jYos1qa0UwaomCjOL89oW5Cz9xCpuAy2wWMA06HN
 /WJhsJCZwXJ0nGNgUazwVv+tcDrSuidCQSAVyIG79YPa0F7QB+CHOihPCo/AeQGCq1vTtV8EXaM
 Tb83pnzyio6vlDeV8MOVSkIOMJM9NdNs=
X-Gm-Gg: AZFdTZcTlRzi+r5dgzFDCOWKWqMGiJ69qqa2zgK/Uct14rRnFIRui/JYLyXdNqRoikN
 5DzCm0ZQktv2XLbL8DrQFFrDBGd5N4L7hXj8oaYTK4/NuSnNqkrqpQIxgJK2Nv8cqUHbjYfAVti
 ujoswovgVJDy6Lcgn4w07GGew0ePL+sSne3nprVhftfq5MFbvHW0u3H7aoV28w3vGb7Z2Oc7GIq
 j8RAOe89vobEjNu7P1pDQXnkZzNP4yrcJKC2IvllYqpA+6QBxv1J6OTjarsqu7tuwe93SAOnhYX
 YYs1jG44zSORncYBbYhmF9UxMB+X2Td7E9XMDpHOHWmELWYK5FQYgvqRzqR8G9/Z0aut0VfX11T
 w2gZv+hoN5VA9UReMgx5awA3MrVPK/aYR9IR5fW72F38zQrxCaeH0FppsmSxbXRhMEfQ=
X-Received: by 2002:a05:690e:12c6:b0:67d:eb6d:746c with SMTP id
 956f58d0204a3-67df44bad66mr15267889d50.72.1796136344995; Tue, 01 Dec 2026
 06:45:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
 <20261130-hw-net-g-new-v1-1-8dfb4ed69875@gmail.com>
In-Reply-To: <20261130-hw-net-g-new-v1-1-8dfb4ed69875@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 22:45:33 +0800
X-Gm-Features: Aa3M54qUhDOth8tW-DJ6Ruz8Ir0D49r8m-rMj7nhGfGzeg6U6sSfOn78MRWSGQw
Message-ID: <CAEUhbmUGrr+zVBewaSrVjfowa0QYfT8Ys8nuSb-fOHziFVUXWQ@mail.gmail.com>
Subject: Re: [PATCH 1/4] hw/net/net_rx_pkt: Use g_new()/g_new0() instead of
 g_malloc()/g_malloc0()
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, Jason Wang <jasowangio@gmail.com>,
 Jiri Pirko <jiri@resnulli.us>, "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb129.google.com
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

On Mon, Nov 30, 2026 at 4:56=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace g_malloc0(sizeof *p) and g_malloc(sizeof(*pkt->vec) * n) with
> typed g_new0() and g_new() allocations.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/net/net_rx_pkt.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

