Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78F4606A683
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sw/PcExF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHfR-0002Pp-05; Tue, 01 Dec 2026 01:48:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHfP-0002Iu-3Z
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:48:43 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHfN-0007rL-ED
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:48:42 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b51871c5c4so77754907b3.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:48:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107720; cv=none;
 d=google.com; s=arc-20260327;
 b=DxXA/feOlrPnt7KX8Vri/ATAzXNVZsxIEYjedMyAbamvrBpdaOTC6QFF4Nk+sFgWy9
 v63HapxYEEVoBOlzyU9fYr6ZnPCv35VHpPdyet+dQL1h9916nakRlbMuUJnGyOrSlYue
 h0vXUkrRTksmnmnT3XcfJ9N4WL9SUjcHNipkj2hF3YMrHSIg343JqRe4LWmKu1CKEnxR
 AWkwc0AFTplxE0kqFAsTd3k4SRgaj9CmqIeOn4MuPr/78ND7HrplKE6WhlMalti47iXp
 U4vvmwQHOTjxyuUFNG6nm0omdDqTUyPDjG/jLdMoERnE0PuLihu/qvxyUrRe6QVGjNhY
 C4zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=7wuH8T9actu2Sqcg7+nWwe8tInppe/UCh+/xHbk8Bt8=;
 fh=qFRJImwOvcUy47w/xZa0bVMPmwnSToieZom3O1I5Dtk=;
 b=h17XoM4wOEfGQuAqywr2hiA1NilLXqHdS3GdIfdiI7XY5JJVJ9yrhfjnArfAJfhTiq
 Dq1Up1jtA7OP3PCHKMhq8pYJTrO1PtNeslYSz05GLTQ0TzcjIcFrJr0+KQr3OESPnpbF
 SP+e2b8WJW7baVmPAlAQQfcdGWVNozbE3h3TuAi8ylU0WwSenVRdxnNrivSPYokEBuX5
 jgY7ru59gBzxgWthACxwiWjz3pL94USNjSfrfwGWvW6RoSN5vM+UtBLqZcUifJzqzgvO
 /2ZUAztZQiA+iC3ZjHIqhcd961nzVjWcVtAALFsH3ZjcZGEC1kAQq0jC9QUMfLB5BXU9
 4Rfw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107720; x=1796712520; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7wuH8T9actu2Sqcg7+nWwe8tInppe/UCh+/xHbk8Bt8=;
 b=Sw/PcExFzwY1erlpz1B/SLX5+2ITCQ74UnfvSGroVCxmIiXVv0qE9YAFOyn6jczOPS
 NPilnsqL7G1OyMfDSyK1oFQZDbTeFOMRCRDWMbsqY1pzADCFJ7ZU4OGPvEee7S+cp3Lf
 VcjJ+g28FWKjTJXyoYkRp+q1WOqzPyVHXCkf6XrgwOd5k24NRy12JVSY3Dmn9V9/XhAu
 F8fMkCRhfdU40ha1d6dn+5KaVljq3tkd6XB4lxA77aLw4NXfZqowrhd02Bm8IyhFMxsF
 6/I3/MEiPx5Az9u6KsO4r1eueUGyZyGgukE8C6r6ja723EmkOmB6H/u/PGBRpyM5Cwxq
 dd3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107720; x=1796712520;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7wuH8T9actu2Sqcg7+nWwe8tInppe/UCh+/xHbk8Bt8=;
 b=nDLa/Pv9UIbaP/1S58AvHFy0S1TTVCOuFesLvmUKccwNGO2zLhkQ5pVIzXnsy7slcE
 L4ce/fXWqZMgZuR9rX0lnmi3g5jUWaLikLyDx40t6U073eu4JGZnZRc1tLqC/iznwE3r
 X/pOq+erQUz+HWgbmooCg5m8kAAUEzYfPOyf+YmtF6zKdfNcwvj8h6QmG67be2YVNKBf
 7oXxLyGWsYwbkkVTHlnf5P3E32ZyN0H0qUB0KdPOEz48KUFVkOkDzLgHxvYEJTThML6S
 rtfQ2p9lc3Ab05sQ7ylcl2SU5+y7heHKLQAVMdV0QYGffZixufypFVMBKyXuwoOoNPCN
 7/6Q==
X-Gm-Message-State: APuU4Z+61g74n5dmzQLGJAXUs8trhQpXVOGWo4CdfY5KQMWmmg1cMcI+
 QanCJHFE8OkSGpTHXPDE81wiYbXXEL8rOoovqOVHG3AyEu1sVWs/XA4T5IPyEobUyLQWAdf3RhG
 3GFhBQf+pAth32q6GKFEtGt+jTnwBLz8=
X-Gm-Gg: AZFdTZdjxIZZRkxM+GKktqd9Teit42muSHq5NlHchrYmDUdpofH3klwrl1yTLaHNzlx
 l1ePEshJhYdV7YfdzjKU2db+uJXPq3LcZ8CjCNLx0pUolyYiCof3y5RSxsRSKXmbfJ5n/EYEqpR
 Mx+DWuse3YyIv+IZm8UyTIiCQnpu9+vDeVsghdwaKnUBd+acTum7U9xwMLoctrsZdvqAa0ksl/m
 o0u+e9qS+7jbtmZ1CC2dkTp8N4Ki1zJCLrtDsMIb0MDBWoIGMoxLi51ayL3oxdHbv80gZ24b1yM
 QvVd+999yNKq0jCy0flDoSSi9EFDfacIVTSW+57iYyeNzjgVLh8pTHGLm8SWpompT5UQZDfkPj1
 FuZ0Ijr7xoK3eIRdolC1/2ppM7S66t5Ix3vfcA3GkppDcAreiYgzufJuZkyvqhnfc7onTTtrW
X-Received: by 2002:a05:690e:1c1a:b0:67d:d7ec:578 with SMTP id
 956f58d0204a3-67dec41e1d9mr15088026d50.15.1796107720323; Mon, 30 Nov 2026
 22:48:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
 <20261130-audio-resettable-v1-8-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-8-8c05d5953617@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:48:26 +0800
X-Gm-Features: Aa3M54rF-_0eA32uUnYer7yaiixVeFvCUM0JXPU58cj-mmDgj-Lb_sE1fh89zmc
Message-ID: <CAEUhbmX=Mc2zF097Sv073L5maQCZLuGL_Ve97v4US+VjH2u9fA@mail.gmail.com>
Subject: Re: [PATCH 8/8] hw/audio/ac97: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Gerd Hoffmann <kraxel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1132;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1132.google.com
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

On Mon, Nov 30, 2026 at 11:48=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_PCI_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/audio/ac97.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

