Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0ED606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=TIqVOHn7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc2US-0002eC-BN; Fri, 11 Dec 2026 10:24:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xc2UK-0002cz-J7
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:24:50 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xc2UI-0005PF-5N
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:24:48 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso1030154d50.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 07:24:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002682; cv=none;
 d=google.com; s=arc-20260327;
 b=lFMhqciCjFr+HfbApaIcXBMJb1wqE1hIKlc/sy5/7ds4Rsh9YAx1m3mARHchiqaoi1
 6hYHvTbnTty4/9RwGRGjHrITUSAbS5tXwH4/GX5XKkow41wxIpV9lrmmPTh35IyA8Yhc
 Vh4WBWm066ey0GEz5d//HmSzCvz6vy/aeQGHo4RkPz7BwzvEuO63PXF6vabK41QNWQ6t
 Kk5K/9fb8KfXkmV0XPXvEsma1Fo+sNmW/O4wMoYq4W+1kveuMSp5zAgqVhP7OUH26CBu
 +e6ZVs6nwNv28yr1TBhtWPNFfQ6n0LOg6pjNYVdGzRlrllSYBWUtEjKWSCkaWNrTBQBl
 1XcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IXWOC0NNc+x/vHZ71AThGSnYOUr33DZKqPAP9h/ejPo=;
 fh=8VyHiNt3g4q142Zo5/Zcy7WQ//5w8klxV4E/Lsj2nb4=;
 b=KjBl9nueOdBS38+eIPujQy+JCYcAv6HJaaVXXca8V8vOWlmQWPGBQKlhEimTZZ+oEL
 R7q/eqlfSrzzMkbQNxOu4ZPHMxTL+Osu0HTuT3kcIVCelPabQ4P/S53CaMr9Md72u8y8
 +yXlsNpJF46QoeX1KaAGfvOOjpE2bX0DeQlWIC1WnfyEaYhV3o0QyST+h9TxNzrOcZUB
 pW/J6eYZjISl1XZ1/XJ6yUMSYDU/ZRS5alVMgzN6qQ6lOR7ZHN9cUo8nSWtRrGDiKDiv
 ecRjfYrHmwovFF7YvVVO6f2bv/jOIHyXN3u1lBZhjd9c8mNKl/xLNQnFL1ETnj9KhkCm
 HQog==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797002682; x=1797607482; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IXWOC0NNc+x/vHZ71AThGSnYOUr33DZKqPAP9h/ejPo=;
 b=TIqVOHn7AMItAOX0HhzkTF74fGJ8NQXe9edtmcOfghNa0FWPAxiYvj71imdkJuP4OZ
 S0RXoJ2Y7ukvy0NFNc0r4Y18aSMqBJ/Wwe/yYV/KnlMIpwzKCQgIsX9NnmyDVzuzwhXg
 6rOXQ179StgPqNhM0nRbhUjXkEa2YFatUXE9kV08hHHHv3R3G43iWo02G0Bi0k3tDKi2
 pKc8koBYRf3KrpcccT1irShSfJRS1Ww/KiYrZt8/QmAyR7pSK9DJD743RFlaVrFb4D8h
 rTI2I1tBJQi0N+lI3wp7e+7R2WuXhAEI2oyFphzWi57vUMJL7ZRyKQqgAQHl6pfrPYnB
 Jcgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797002682; x=1797607482;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IXWOC0NNc+x/vHZ71AThGSnYOUr33DZKqPAP9h/ejPo=;
 b=GjeP92g7CArvq24nM2dKBJiIvTkqeOziHpEy7IIpnIBqq1tKgpX7riTvAq69+vVtyO
 HUdccGGuQ+BxdznlNvJANoWbHpl1v06NXrLdhgwdQvcQC4v8JSqeM+O72oEDb97IqyLl
 1y0XEX4F7kJBTzlQvmSAvaNKwsvg+RY4H9VP2Lh2W3feMoIGH96Vwlw6878x8y9ucB7Y
 eSPY/LtbgSccOH0MSFqs7VJQV4JERUalp0LXnYWLNN9nMckD+IuDdrSxGFaSvBRgAP5p
 OS2MnRtfhfL1jyokCDJKl09O+Pk+SMOX7drjOCUTsPa7M9XYUT0UA4w7pItsLpsDf6Ga
 AVjA==
X-Gm-Message-State: AB4q+uHZzoK9ctHbE6m3GB6zM7apSo8Z+TPZj9kfCdC7cQGFoHnIBar/
 1pK+vcrOBJelHoyx2e/1xTB0RixOoGjvu0uXhsQdrYMLpyqwerUC8YIrYwlSCq/jWHSMKKjva4i
 yIe+Zb+f4/fCAlKiGx9dx9AlejvwfWx7ETCazQfegrg==
X-Gm-Gg: AZFdTZd18yT7AXDRS63AE4rKdgo1jRmvI1+dHMFNbsckKIp+kxHAmovTw6IU7Nb70ap
 y933c75Ib3YOUOUVycwgnbb/n81ZUW/BD9grMMbFDAwjPpz9juO73gxz/iB3/tNNZ7qIzZ1vOAz
 rxntiCcj+AegrpyxKfqrgx7NrWrWo6QvJTnm+GvEC0ZJu2QCfSh2+bY0IOC3kNu9udqh9Qntzz4
 4gKoNlpbASRK+8rElkAqppZUDXVcaVv1kCkxQmtfuV3eea/gwHmRn4kihOOF44D29c4JRlQfZzb
 cTxGTldE8QFCKMKlJhUjzonLQR5SvIa5vGsHcND//ZROj7TB1uGD0eYJokwudpmvY1Yf5Tsyi5d
 K4KPkH+VJ9zqNH7DgzlO9+IknNDjLp2UpTYkDDBlHVzPdKHaQyP+Cp58fDBWfPiuzN8dOxg8IXa
 zRADIBPxqy2Vf8s+swrYA+MtwVPQ0=
X-Received: by 2002:a05:690e:4147:b0:67d:b155:883d with SMTP id
 956f58d0204a3-68054e9eaa6mr937272d50.16.1797002681920; Fri, 11 Dec 2026
 07:24:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-ufs_fixes-v1-0-cd67a74b1ae3@oss.tenstorrent.com>
 <20261129-ufs_fixes-v1-2-cd67a74b1ae3@oss.tenstorrent.com>
 <179698620828.134616.2945254350226742377.b4-review@b4>
In-Reply-To: <179698620828.134616.2945254350226742377.b4-review@b4>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Fri, 11 Dec 2026 09:24:29 -0600
X-Gm-Features: Aa3M54p1GdVR1JJUqt7zUurIeU7yeKz_FztwvElcvumWWZX5XsF07SyfQOvSat4
Message-ID: <CAEev2e9=MOe-P33+=kbJERUARUL0TgTfLr+oi0hgsHtSETdOKg@mail.gmail.com>
Subject: Re: [PATCH 2/2] hw/ufs: Add minimal model for M-PHY TX/RX FSM states
To: Jeuk Kim <jeuk20.kim@gmail.com>
Cc: qemu-devel@nongnu.org, Jeuk Kim <jeuk20.kim@samsung.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, mps@arvanta.net, 
 tgamblin@baylibre.com, j-young.choi@samsung.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb12e.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jeuk,

On Fri, Dec 11, 2026 at 4:50=E2=80=AFAM Jeuk Kim <jeuk20.kim@gmail.com> wro=
te:
>
> > Add a minimal model to track the M-PHY TX/RX_FSM_State so DME reads of
> > it return a value other than 0 (DISABLED). The following 3 states (alon=
g
> > with transitions between then) are modelled: DISABLED, HIBERN8 and SLEE=
P.
> >
> > Some Linux drivers poll TX_FSM_STATE regularly (before/after
> > hibernation) and expect to see something other than DISABLED. This
> > spams the dmesg logs with prints like this. This patch gets rid of thes=
e
> > prints.
> >
> > [   25.827278] ufshcd-spacemit c0e00000.ufshc: ufs_spacemit_check_hiber=
n8: invalid TX_FSM_STATE, lane0 =3D 0, lane1 =3D 0
> > [   25.827327] ufshcd-spacemit c0e00000.ufshc: ufs_spacemit_check_hiber=
n8 error
> >
> > Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> > ---
> >  docs/system/devices/ufs.rst |  8 +++++---
> >  hw/ufs/ufs.c                | 14 ++++++++++++--
> >  hw/ufs/ufs.h                |  1 +
> >  include/block/ufs.h         | 10 ++++++++++
> >  4 files changed, 28 insertions(+), 5 deletions(-)
> >
> > diff --git a/docs/system/devices/ufs.rst b/docs/system/devices/ufs.rst
> > index c493806d53..7f3dc0e5ff 100644
> > --- a/docs/system/devices/ufs.rst
> > +++ b/docs/system/devices/ufs.rst
> > @@ -80,9 +80,11 @@ Limitations
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> >  * UniPro and M-PHY are not modelled. Only the UIC commands needed for
> > -  link startup, DME attribute access and hibernation are handled; DME
> > -  reads return fixed values, and DME writes, power mode changes and
> > -  hibernation do not change any link state.
> > +  link startup, DME attribute access and hibernation are handled. Most
> > +  DME reads return fixed values; and DME writes, power mode changes do
> > +  not change any link state. M-PHY FSM state is modelled with 3 simple
> > +  states (DISABLED, HIBERN8 or SLEEP) and DME reads for this return
> > +  the current state.
> >  * Only the ``QUERY TASK`` and ``ABORT TASK`` UTP task management
> >    requests are supported; other task management functions such as
> >    ``LOGICAL UNIT RESET`` return ``TASK MANAGEMENT FUNCTION NOT
> > diff --git a/hw/ufs/ufs.c b/hw/ufs/ufs.c
> > index 4a5b07b102..cfb449cf7a 100644
> > --- a/hw/ufs/ufs.c
> > +++ b/hw/ufs/ufs.c
> > @@ -394,12 +394,16 @@ static void ufs_process_db(UfsHc *u, uint32_t val=
)
> >  }
> >
> >  /*
> > - * Return canned PA layer attribute values. The emulated link has no P=
HY, so
> > - * these are purely declarative: u->params.num_lanes in HS-Gear 4, FAS=
T_MODE.
> > + * Return canned PA layer attribute values, except for M-PHY FSM state
> > + * which is tracked by u->mphy_fsm_state. The emulated link has no PHY=
,
> > + * so these are purely declarative: u->params.num_lanes in HS-Gear 4, =
FAST_MODE.
> >   */
> >  static uint32_t ufs_uic_dme_get_value(UfsHc *u, uint16_t attr_id)
> >  {
> >      switch (attr_id) {
> > +    case UFS_ATTR_MPHY_TX_FSM_STATE:
> > +    case UFS_ATTR_MPHY_RX_FSM_STATE:
> > +        return u->mphy_fsm_state;
> >      case UFS_ATTR_PA_AVAILTXDATALANES:
> >      case UFS_ATTR_PA_AVAILRXDATALANES:
> >      case UFS_ATTR_PA_CONNECTEDTXDATALANES:
> > @@ -430,6 +434,7 @@ static void ufs_process_uiccmd(UfsHc *u, uint32_t v=
al)
> >          u->reg.hcs =3D FIELD_DP32(u->reg.hcs, HCS, DP, 1);
> >          u->reg.hcs =3D FIELD_DP32(u->reg.hcs, HCS, UTRLRDY, 1);
> >          u->reg.hcs =3D FIELD_DP32(u->reg.hcs, HCS, UTMRLRDY, 1);
> > +        u->mphy_fsm_state =3D UFS_MPHY_FSM_SLEEP;
> >          u->reg.ucmdarg2 =3D UFS_UIC_CMD_RESULT_SUCCESS;
> >          break;
> >      case UFS_UIC_CMD_DME_GET:
> > @@ -457,11 +462,13 @@ static void ufs_process_uiccmd(UfsHc *u, uint32_t=
 val)
> >      case UFS_UIC_CMD_DME_HIBER_ENTER:
> >          u->reg.is =3D FIELD_DP32(u->reg.is, IS, UHES, 1);
> >          u->reg.hcs =3D FIELD_DP32(u->reg.hcs, HCS, UPMCRS, UFS_PWR_LOC=
AL);
> > +        u->mphy_fsm_state =3D UFS_MPHY_FSM_HIBERN8;
> >          u->reg.ucmdarg2 =3D UFS_UIC_CMD_RESULT_SUCCESS;
> >          break;
> >      case UFS_UIC_CMD_DME_HIBER_EXIT:
> >          u->reg.is =3D FIELD_DP32(u->reg.is, IS, UHXS, 1);
> >          u->reg.hcs =3D FIELD_DP32(u->reg.hcs, HCS, UPMCRS, UFS_PWR_LOC=
AL);
> > +        u->mphy_fsm_state =3D UFS_MPHY_FSM_SLEEP;
>
>
> Could HIBER_EXIT report STALL? PA_PWRMode is fixed at FAST_MODE,
> and SLEEP is the low-speed idle state.

Yes, will update this patch to use STALL instead of SLEEP.

I will also add the check for num-lanes=3D=3D0 you requested in the other
patch and send a v2.

Regards
Anirudh Srinivasan

