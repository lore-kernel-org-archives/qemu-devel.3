Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1D6606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QZt7hvPc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QSQtROzm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe5dj-00014s-QL; Thu, 17 Dec 2026 02:10:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xe5dh-00014S-Cu
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 02:10:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xe5df-0002Vd-Ci
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 02:10:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797491453;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LPwnIQxpHRhv4ndJsRx0DsWqeLVoWl+pRLDWuTVnei4=;
 b=QZt7hvPcUbaCRYmb39N3WHAm0lnI6vUOdysZj1w4D5S9FZJupadYZCrajKPeIPdMNjsqGQ
 np0u6HG8psImL65lNw/mxJ0IZ6/bvwNPsgYwTq6XRyEbxfIPo6Cf2aVyBZDZjVn/u8R2Fn
 gzv+hOkbiDBvEz2j8WPGmFg5KIY4FPs=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-281-u4R8wr5tMKSS_f_ofsK5Cg-1; Thu, 17 Dec 2026 07:10:51 +0000
X-MC-Unique: u4R8wr5tMKSS_f_ofsK5Cg-1
X-Mimecast-MFC-AGG-ID: u4R8wr5tMKSS_f_ofsK5Cg_1797491450
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f400b34631so6085685ad.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797491450; x=1798096250; darn=nongnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LPwnIQxpHRhv4ndJsRx0DsWqeLVoWl+pRLDWuTVnei4=;
 b=QSQtROzmL6iXVOUg6sLqAgdJ7Tn22Br6UZjuqaIboVYkubQdIdWyVURYhfu0lFSZBP
 Kdw3kwTwybZh1+40z0lbaW0anvf3UioNjzSV5XMWZCumUQMaWBeTr+5A8MJEzeEGLWbW
 XXDr/49sNF375mAurRPznRAIWtNU0pDgb6herjGwsN0UXvm85BSU4VldV6ZiHpz5hICi
 MYR46Z+4fVU+vcSon+1G3Ryb1wvBc4g4ltcuq4WyWsHoov5phrat7QQU4JXlGQp4can9
 znkiWV1QgLbdmHHWdwz367VIJv2G63ClqlVi7r5CylGOW7Ed82yJLk21isG6l+Jv8EtF
 NfkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797491450; x=1798096250;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LPwnIQxpHRhv4ndJsRx0DsWqeLVoWl+pRLDWuTVnei4=;
 b=FK+EG2cinz3JiuF79blQxCEE/gz5dyQL6rlRQ5PDkcp+ryek74z1EJI4VxMz0mKPU4
 IejK/VTXPwq46eogs1OlLnmRlm3nL7ohSDmHDbM9MVsOQsJWlLcGQZwl0lsyqjteCCDN
 81iAhC+IJfT/E7ZgvtJABFqWoOTn4/uAOjXG1VgySZWYcnmNHXTpbizFiTbtCQs3Q0N5
 39qwH66aEczeidwtPuCj4e4mmqM1fT6c1uV0PVSyGemo4XngbZwY5Lv0uTAqT8VWRwnM
 b4z/bY0vkO35XAruwvte6UO9VFrK7EwWQyP50a3+tHEth2Znzm5RP+ZS2MzgtxE4V0No
 wEhA==
X-Gm-Message-State: AB4q+uGfaUcjIsiWCXKCEESEUd/DkGPpQW6FzAgYrwvfcA9RpkmMpQRw
 MIOTWzYIlh15tJ6+4YzZigYQm2rWOy36uRA++QHz4oVb71IpP/K9Mj5FALZe1vUF7IZlMyWYVn4
 mPxmEGMJKUHpHaekAP4QgP6S1P/i7cEIzAUtk//kZOJnQ2JbV+B2b16fo
X-Gm-Gg: AZFdTZfoW5sotVMxD9NhvPvPeZEmGq4ORDrVaLuiLtc8NP845EDvUgF/bp9uS6fiQgy
 Kn0goIwm4f3MeOU5kiwxubLsbeJ4yIRr64Ac8xXsg+lECeq1mW+wDRN+lYmBfmiTxFia8LMBdAk
 VIw1DRpj2KXx9MsHnK+asyLVtBiSL2HN6z1z3cZgU76P994wLo43t9aQzgqweKDS7q/6MXmMO2z
 66xuoUXB2A2839jOl3i1nXXx8WbrXYh+4OB6yEa3W49HOdbesOChqTNN8tMbDNiZgwvn3wQloV8
 WSEaWFQ5JJTuwfTED0tj2J0aBp4li6tVfhRf/cs8ZF8yvIdmr7+zIsDyhXSmwCxarFzadtTWlL8
 5/E3Ek0JuI76cUuXOmzRqdwZresw604nce7q/680WkKJB4SlzPxdb/4Cj7w6KImS5TRoP+JRRVe
 +PYd3V5swKHQH8M6+wh1td0uFuCy5vgyTCA8YH
X-Received: by 2002:a17:903:2308:b0:2f4:9703:a118 with SMTP id
 d9443c01a7336-2f548b6ec2fmr9098505ad.18.1797491449789; 
 Wed, 16 Dec 2026 23:10:49 -0800 (PST)
X-Received: by 2002:a17:903:2308:b0:2f4:9703:a118 with SMTP id
 d9443c01a7336-2f548b6ec2fmr9098355ad.18.1797491449306; 
 Wed, 16 Dec 2026 23:10:49 -0800 (PST)
Received: from smtpclient.apple ([106.219.132.68])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a56697sm64478925ad.30.2026.12.16.23.10.46
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 16 Dec 2026 23:10:48 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
From: Ani Sinha <anisinha@redhat.com>
In-Reply-To: <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
Date: Thu, 17 Dec 2026 12:40:33 +0530
Cc: qemu-devel <qemu-devel@nongnu.org>, qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>, kvm@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <E660E9A5-3B09-4D3F-A62D-29B620287B74@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
 <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
 <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
To: Michael Roth <michael.roth@amd.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)
Received-SPF: pass client-ip=170.10.129.124; envelope-from=anisinha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 12 Dec 2026, at 4:19=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>=20
> ATM I'm leaning towards just doing this for v3 as a minimal fix for =
now:
>=20
>  diff --git a/target/i386/sev.c b/target/i386/sev.c
>  index 80c4263cff..738e7607b5 100644
>  --- a/target/i386/sev.c
>  +++ b/target/i386/sev.c
>  @@ -2137,6 +2137,7 @@ static void sev_handle_reset(Object *obj, =
ResetType type)
>           return;
>       }
>=20
>  +    cpu_synchronize_all_post_init();
>       sev_add_kernel_loader_hashes(&sev_load_ctx, &error_fatal);
>=20
> though it's a bit ugly that the kvm_reset_vmfd() sync and the one =
you're
> adding in igvm_reset_hold() become redundant, so let me know if you
> think we should do something a bit cleaner.

Michael, do you want me to send a patch based on the discussion or are =
you going to?=

