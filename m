Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43361606A6AD
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p6FIaAx0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ8bI-0005F9-PB; Thu, 03 Dec 2026 10:20:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <changyuanl@google.com>)
 id 1xZ8bA-0005EX-0L
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:19:53 -0500
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <changyuanl@google.com>)
 id 1xZ8b7-0008DT-Jw
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:19:51 -0500
Received: by mail-vk1-xa36.google.com with SMTP id
 71dfb90a1353d-5eadadf23e5so9827545e0c.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:19:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796311186; cv=none;
 d=google.com; s=arc-20260327;
 b=L8/j7MdmwUJUzzjkROpM/jGR1E7P1Wd8AVC4m/HwaUG0TnmCfzHepymDjOLLZ0EuYD
 tRU5j++zeTgKbhbBTolwhwf3KrVEe2afCFWd3kGUth0E0J7H57Ue/UPzztC1da0/KtK2
 O1U925q8PiFW9/6/0jMgXS4qotss3BPQ94AyI53hlVJ5uW+xxUIwZrJka6Gt6vTj2BOQ
 hPxmK46J9s9fhIv7Xk2aa7to5k1gndwCwc56khKrJRnLO3L41zWF3CBNFM0n1D2powS2
 hOm0raG/O69vFB8oTnuNNE4Tq7Fvu0WdE1qTadFKhmpuMrbOafZcqENgncI9md69gP2l
 HSog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9GQS+WamD6ucfcmijvOqQbTLjghcJYH+quS+9h4rhyo=;
 fh=J+BJdbJUC2dBZEKKz60ff/mBCOVsEXF7pMCijIe7S4I=;
 b=UKuBjndnWus5o2svChtjzf50zqcpK6SAJ+pRL7dK60fJwF5XNQ0q1mvkOlpzx7VdIq
 oY2/7q4NiZxmu5/RmqrGckeKoCPg2JnW3s1e8k3axN9p05P1inodQlgfhQ9TzoewWPbO
 vdyYh9JlmqhwTrIqfT2q4k0EEK+JCeudyYqB77pi9TxPhehCnnxbZIFTXhqtie7LB3uf
 33SKmaSgQkROKr0NfIhBpSiI1ErfhVyalakm572qgc20WVHebgnXzBVPgB8Yqa5Sq4dU
 HFr8Hl7rfGLhGBgoR5lghzESu7kh8YTI86UVqFobLpMgF3fyWSIt6gX92rqaYb1mkisI
 gu1A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796311186; x=1796915986; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9GQS+WamD6ucfcmijvOqQbTLjghcJYH+quS+9h4rhyo=;
 b=p6FIaAx0maqtV6zwnxjY2nJSKpMY62PMuPX+15VER48+al32xQRPZORtI7fVSihfXs
 dQXD0ea2F83fVFPoTDmXo2TPdmr5lSLs9lxZOozS/gNRfztwbZuiIZeKNfVMQ+OeuF3g
 EQW7SDfYYIjIUdsudUpNMVQtq3iYiZnNDbq4oSdqoB7rMMr3S32WlX6FFL0XthcVinvE
 mxbq776tAbl2rbWI6DUx4C5OcGgIUoRpyF+7Y9r2BW2McTNfHHtwOMa15UZoYE1R5NNd
 pGfpMTZOGTtbi9yUuzQNHkv90TQ9B7QnzroCAjE5vurFABOui0Rnic/9u9nrgrBh8Yve
 ZyZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796311186; x=1796915986;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9GQS+WamD6ucfcmijvOqQbTLjghcJYH+quS+9h4rhyo=;
 b=gYGpd7CuFjK2YriYSQBzX6CgoS3TuiRPjb31XuX3aMC3Z4CBFkiTU7pYXO2TK0EWqK
 1W7r1NEMQfTFeSZj1scr49K6zCIDcJ9VKJOXFsw8LkJegLk9bbdIVMaWOYh8/e7VC7Rx
 pd9KB9Sn26h1rZe9G/c9SI9gXMYEHnzT5r2IXaGYMiW1nidOTeWRCb48lonNwRJzBjeD
 K3Tb50rdeQmAA9iNg9E6MQFanA4EtYk5tHVMD3JA5dmT6ynqymTphIY6E98g4Aq3bEhu
 X6v1nFXhgHdp94inCnz3unln6Aoyh1NMK71swRt/quT8shqGWcNgsnveldQcEwwqOkEM
 oGrg==
X-Forwarded-Encrypted: i=1;
 AL+hErGTXtr+loynfFymmggvu0T/zFkQ6Rws8RhJfayYuQa+Wt5IwrDz/PlK1KbgMZXMrZGQ1V5lpppyDmY4@nongnu.org
X-Gm-Message-State: APuU4Z8ZtSOpjUsyNpbA4sLablaZKMg8BGeMxwuGIEinaEZJZDJBlKl5
 1vh+bL8myyw8Qo/hxSCDCHXHxBF1aWxTTyDTQ4pXfAR4HU/UYHZPB8FC+lvHeyXHnWy0rZONGjD
 S4gLfzgGi1EJWWH60ogON/LAnJtkH3umY/yNJVv1gv9HAUUJNazwslCc4noQ=
X-Gm-Gg: AZFdTZfGxERF+DhTIhgyx9t8OFN+X7IVoqawXXA2bPchXTeIAd7+Rc2RyAuwcB6lmlg
 75C1y0j4WyBFpsec8bnwBYmOCjN40MfsVOMFNSOGUONb+a+E0x/c6LsiepBGYX3lhhb3fnhC8c3
 8lY6USzYrEOgS1mfXqTrC+urP0QH6cmyK1BJSbJLWTZiRUJ3P+/PdcBXUu9LC8AMbB1oWP25/8l
 dNh618kyHPflKJu5qW6tFd6yURk5o9zldVXI3ZyWe0wqP6rzkIuu1O6t1/9aDvNMr17ArCAQwy+
 KmlC3cU3cbXvo/XAK/CeWA79ZCQfT0bt4ag1ObFDl5t1WktBhNu4MfP/j75BR+CBSeCAgjkyRnd
 GNOv/sh4WPiGBxVez4zYwEz6CJ+gLAzqVrFCk22KlKBDMT7ssNqnuqSASPs1KqQwTvNBUnkwiS8
 DmDuS+lxLvp1NH0Pvh+D/kUMTnGzoFtDu+J4dJuC00VWS0Mh501QFUUUtJ279noila7KywhZEmu
 GAquj0uhuxXKbt/mEG9gXkWd8KLtZdt
X-Received: by 2002:a05:6122:3d10:b0:5ec:16d2:4537 with SMTP id
 71dfb90a1353d-5ee8aebfff6mr31219358e0c.7.1796311185249; Thu, 03 Dec 2026
 07:19:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <aw6rCnYaXneeFjaX@sgarzare-redhat>
 <20261201151024.544854-1-changyuanl@google.com>
 <aw_h2AFpqwAiuQZ8@sgarzare-redhat>
 <ca697fca-d278-473f-af49-73cb566773fa@oss.qualcomm.com>
 <axBqOXRPBvSgbwge@sgarzare-redhat>
In-Reply-To: <axBqOXRPBvSgbwge@sgarzare-redhat>
From: Changyuan Lyu <changyuanl@google.com>
Date: Thu, 3 Dec 2026 10:19:08 -0500
X-Gm-Features: Aa3M54rFn4GGur7RcoVTwNrBdZCS5Ol1U0hCyiYV9FhD48LHaCr_5bZc5Uhz5AY
Message-ID: <CAGzOjso7_k87Jkokxu9n9rZB5b=5FeW8H+=1E+8TpZGfSTDdaA@mail.gmail.com>
Subject: Re: [PATCH v2] libvhost-user: honor the offset of
 VHOST_USER_GET_CONFIG
To: Stefano Garzarella <sgarzare@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: mst@redhat.com, qemu-devel@nongnu.org, vhost-user@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::a36;
 envelope-from=changyuanl@google.com; helo=mail-vk1-xa36.google.com
X-Spam_score_int: -175
X-Spam_score: -17.6
X-Spam_bar: -----------------
X-Spam_report: (-17.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 1:59=E2=80=AFPM Stefano Garzarella <sgarzare@redhat.=
com> wrote:
>
> On Wed, Dec 02, 2026 at 07:33:41PM +0100, Philippe Mathieu-Daud=C3=A9 wro=
te:
> >On 2/12/26 10:16, Stefano Garzarella wrote:
> >>On Tue, Dec 01, 2026 at 07:10:24AM -0800, Changyuan Lyu wrote:
> >>>In the vhost-user specification, the payload of VHOST_USER_GET_CONFIG
> >>>carries an offset into the config space of the virtio device, an acces=
s
> >>>size in bytes, and a byte array of that size with the contents of the
> >>>config space (see "Virtio device config space" in
> >>>docs/interop/vhost-user.rst). So a front-end may read any part of the
> >>>config space.
> >>>
> >>>vu_get_config() hands the payload buffer and the size of the request t=
o
> >>>the get_config() callback of the device, and ignores the offset. The
> >>>callback takes no offset and fills in the config space from its start,
> >>>so the reply always carries the first bytes of the config space,
> >>>whatever offset the front-end asked for.
> >>>
> >>>QEMU does not notice, because it always reads the whole config space
> >>>from offset 0. A front-end that forwards each config space access of
> >>>the guest driver gets wrong data for every access at a non-zero offset=
.
> >>>For example, with a vhost-user-blk export of qemu-storage-daemon, a
> >>>Linux guest gets the low bytes of the capacity in place of num_queues
> >>>and fails to probe the device:
> >>>
> >>> virtio_blk virtio0: MQ advertised but zero queues reported
> >>> virtio_blk virtio0: probe with driver virtio_blk failed with error -2=
2
> >>>
> >>>Ask the callback for the config space up to the end of the requested
> >>>range, and move the range to the start of the reply. This keeps the
> >>>callback as it is, so no device has to change. Reply with an error, a
> >>>zero-length payload as the specification says, if the range does not
> >>>fit in VHOST_USER_MAX_CONFIG_SIZE. The callbacks already reject a
> >>>length beyond the end of their config space.
> >>>
> >>>Fixes: 0bc24d831e49 ("contrib/libvhost-user: enable virtio config
> >>>space messages")
> >>>Signed-off-by: Changyuan Lyu <changyuanl@google.com>
> >>>---
> >>>Changes in v2:
> >>>- Separate the get_config callback check from the offset/size
> >>>bounds check
> >>> and unify the error path with goto err (Stefano).
> >>>---
> >>>subprojects/libvhost-user/libvhost-user.c | 33 ++++++++++++++++++-----
> >>>subprojects/libvhost-user/libvhost-user.h |  2 +-
> >>>2 files changed, 28 insertions(+), 7 deletions(-)
> >>
> >>Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
> >
> >Is this a fix we want in the next 11.2 release?
> >
>
> IIUC it's broken since we started to support those messages (2018), so
> more than 8 years LOL. I guess it's not super urgent.

Hi Philippe and Stefano,

Thanks for the review and feedback.

The patch is not urgent. Please feel free to queue it for whichever
release you consider appropriate.

Best,
Changyuan

>
> Thanks,
> Stefano

