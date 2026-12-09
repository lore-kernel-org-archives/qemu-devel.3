Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 554DD606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YuPluO3K;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qnL6nNT8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbCJm-0004M9-6R; Wed, 09 Dec 2026 02:42:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbCJk-0004Lz-5z
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:42:24 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbCJi-0005vv-4g
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:42:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796802133;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bgQRJ4UF6vb/xXk/H1Bcu/i2c5lzf4U/NTkCy/Ste0s=;
 b=YuPluO3KNgerj+cHHcgnfvn4tdeD94VY2dwTMq+pX1thOiE3ecIzW6F+E7QUmGn2E7tmRY
 m8bjujXLP10zvSYRC84DPfbiP40sXe4g/hOUVEXN+MngYhWTheMYZYGQ34kG1SWwYEqq4c
 h1PpU5MvjIfpyOwEYWourWbDZAjb6bE=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-422-9I83fg_mMMeKG-JrRIp8mA-1; Wed, 9 Dec 2026 07:42:11 +0000
X-MC-Unique: 9I83fg_mMMeKG-JrRIp8mA-1
X-Mimecast-MFC-AGG-ID: 9I83fg_mMMeKG-JrRIp8mA_1796802130
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b5361fb600so597880a91.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 23:42:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796802130; cv=none;
 d=google.com; s=arc-20260327;
 b=sIVvDpH4fsdyBJMCf1icDqXKuR/Stcfjdl8De9cn94U5B3YldanmS8aiNFugi0pF7l
 xLCi44AU5I1sMCGpZhTJ3KfruIxjUuJ5SojI9RWL4BuCDt7kGa5Su7CcKQbPlALq/lZc
 QbYh1HV5UMkgfVNpUMNEJyjUNhq0KWJescw7/av3k7m1Tr34vPUSl9vY+gC7E7/4y1Zy
 Vv4xp/zb5To2GgNllwxrEskdMYKEJ+Xl47fUikC/gXwpeq4cq1s3Yb3lU2sYEP4o457l
 zFiV30GYRqILXxID974GMUX6zRL1eST2dWN6i1oWx/n5ZKWw448pFhsnP1htumUxZSkk
 qJPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=bgQRJ4UF6vb/xXk/H1Bcu/i2c5lzf4U/NTkCy/Ste0s=;
 fh=muSZv+uBKCNqJveXxXZuFXjArAKIzqQTrVic4Vt9obY=;
 b=o2i1UmFAuniKLppWGlKnGUHlhaBPnpcrOuWmSIB+tjIuj+pwZDd6qWiFBMSF0TjLRf
 LYtod3DfvtaKpYmfmTSFcqz8Dov4zV0vH++KIncfwySUwyUWWnKN+U063t1nyDwqlRsE
 ro2wPLSX3n0M8ry9QoKSk3l1OoSMJ9UxLadwO0j79bRLJWjWqLXfiqZ7OG6yyp4hs+Tg
 VbUHF2xPhgpK7be9IqH+BG1i2hyak9dbggTiTwwg3yCS1kYB1usyZVRbDJpTbYHN28aC
 6ZOGR0g8VBsKUwYY4hmUo+I5IWh3bZccp8qC2GBdmgVGq9OhA7PUQNPm7Hm02c3Bypr3
 DAcA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796802130; x=1797406930; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bgQRJ4UF6vb/xXk/H1Bcu/i2c5lzf4U/NTkCy/Ste0s=;
 b=qnL6nNT8fyJcW0hIqpl4ow0YKuASdsMk0Zeaqb5N/EdicOCLnMZAa59DmUbQE3P1Md
 z/Jzac7MFncYHBBNwX9ATiioj75nWn75wA+N5wIkb94hdr7l0UBedzGYJX16MgekPXTz
 i+iBalyYLqKka57iVVKcexmRX7VrrUfT3P4mWkOOriJoEERjBcnwtKXZqboTadIjDAls
 dmc7TI2isGQ0vf4vuhoLgwZI+3jymFcs0E9hkDD5jSdU90ICQk/of49NgkbfLlC/tqFp
 91AD2XE9Q+cgnpQpJ5dzsT742EV2j5N+kha7p12fk8hxd47hzm58Al2slGlKBcm0ogIh
 9UQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796802130; x=1797406930;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bgQRJ4UF6vb/xXk/H1Bcu/i2c5lzf4U/NTkCy/Ste0s=;
 b=OIo9WtTD6vd81lhrdAEuQ2iWOwPt7tefvoPfWw3f8/UjZmAq5KAjcIr9NhxyxAOHSq
 XwsBGn57JmY8m17AohcEvRhlvExlxs1hC7a1uAQHDi6OFHcMsaauUC7wje8sAGEYmodI
 Mo2S00y2K7pTi34B1fGINzAfcsWxNhtGd3HAJwNDjVaIeGC4JcaywaImhJhIpUzHhcUR
 NLl9FeCNENUJQcK86/jLHPu98J8k1F4KpvmW3W5tpCq/D6ZFqb0QswRnJ2FS9uPfUlcY
 X02Q9lrQ0viRBc5vC2imFPxsPteNHq71GdUvY5W0y7mK42qE1ZtIOZs8hQPsjCaR8Jxt
 LlEg==
X-Gm-Message-State: AB4q+uG9v0a48tbPsofR4AI5X/IHSJiXjCb2NplUYnfxtYyPgT4ZIFeR
 jGdfmRcDN93ugzsd4QWzYJXsI+Ji4o+CumjMbOjn4h5ip7hr0mK9nPUdmvEuFEAaosB535kWQPp
 s7nZ+kJSQJjw3kRWoFmSAbDKk60y2UGWQwioV+bCczzZGFebJ52WyYitzbCOzej3QkKATOlj9aA
 JjfE1OrnPl508DBEZcHlJP0sLr/4BDPeo=
X-Gm-Gg: AZFdTZcq5E+vD8nmRRKsaUghqgNPZoV4oReKAYhOEnGmgo+zTeG6kOkfBIwRY6w01HZ
 tF414upsch02fj9PW0D/YCXeVwHwRjxWzmMtBh+GuSavDRJ/nvLQbyWKXp0kGD7dP5demzhpZqF
 CQktnZNzGKOM8w6ubf1sPxMKPoxyJHHNkJzGjZbaCOaPWyOIBmQmb2L2n4QUy7419ihTwNmOdTW
 kP+tMQCzpeduVFa+1JuKqEzFW60KKOmSavi+pA6P2fZwMSBbz5xNWyEQ8VXprN2s7SdmJCRYuZR
 Jg==
X-Received: by 2002:a17:90b:4990:b0:3a8:32f2:f4a5 with SMTP id
 98e67ed59e1d1-3b86f386dbcmr2284866a91.53.1796802130363; 
 Tue, 08 Dec 2026 23:42:10 -0800 (PST)
X-Received: by 2002:a17:90b:4990:b0:3a8:32f2:f4a5 with SMTP id
 98e67ed59e1d1-3b86f386dbcmr2284847a91.53.1796802129829; Tue, 08 Dec 2026
 23:42:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208152656.3000531-1-liguangshuo@mail.sdu.edu.cn>
In-Reply-To: <20261208152656.3000531-1-liguangshuo@mail.sdu.edu.cn>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Wed, 9 Dec 2026 11:41:58 +0400
X-Gm-Features: Aa3M54p1yxpGojAmhT7a7JnACy2HlV-NdhrgyqzQJRxfdDoNkhomA3YYtDz--RY
Message-ID: <CAMxuvaws7poYkXbjwRew1VVU8aemqKD0dwStMfBHNZMx2YEHFQ@mail.gmail.com>
Subject: Re: [PATCH] backends/dbus-vmstate: avoid UAF and double-free on
 duplicate Id
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Tue, Dec 8, 2026 at 7:32=E2=80=AFPM Guangshuo Li <liguangshuo@mail.sdu.e=
du.cn> wrote:
>
> In dbus_get_proxies(), 'proxies' is created with key_destroy_func=3Dg_fre=
e
> and value_destroy_func=3Dg_object_unref, while 'id' and 'proxy' are
> declared with g_autofree and g_autoptr(GDBusProxy).
>
> In GLib, g_hash_table_insert() returns FALSE when the key already exists
> in the table, but it still frees the passed key via key_destroy_func and
> replaces the value (taking ownership of 'proxy'). Returning NULL before
> clearing 'id' and 'proxy' therefore reads freed 'id' in g_set_error(),
> double-frees 'id' via g_autofree, and double-unrefs 'proxy' when both
> g_autoptr and 'proxies' clean up.
>
> Check g_hash_table_contains(proxies, id) before inserting, and transfer
> ownership via g_steal_pointer() on insertion.
>
> Fixes: 5010cec2bc87 ("Add dbus-vmstate object")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

good catch
Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>  backends/dbus-vmstate.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/backends/dbus-vmstate.c b/backends/dbus-vmstate.c
> index 7d5b58b4c9..d8c4379972 100644
> --- a/backends/dbus-vmstate.c
> +++ b/backends/dbus-vmstate.c
> @@ -141,13 +141,13 @@ dbus_get_proxies(DBusVMState *self, GError **err)
>              return NULL;
>          }
>
> -        if (!g_hash_table_insert(proxies, id, proxy)) {
> +        if (g_hash_table_contains(proxies, id)) {
>              g_set_error(err, G_IO_ERROR, G_IO_ERROR_FAILED,
>                          "Duplicated VMState Id '%s'", id);
>              return NULL;
>          }
> -        id =3D NULL;
> -        proxy =3D NULL;
> +        g_hash_table_insert(proxies, g_steal_pointer(&id),
> +                            g_steal_pointer(&proxy));
>
>          g_clear_pointer(&result, g_variant_unref);
>      }
> --
> 2.43.0
>

