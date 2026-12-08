Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB55606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dgTOPy0P;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i+DqpWAs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xav5C-00021X-0O; Tue, 08 Dec 2026 08:18:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmatousc@redhat.com>)
 id 1xav59-00020u-FM
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 08:18:11 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmatousc@redhat.com>)
 id 1xav57-0006FY-Rm
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 08:18:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796735887;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1HwzsfQuOvYHgb2TeY27c13HNKOzVuBLVPQjGSB/kFM=;
 b=dgTOPy0P5MWFLnmB5RvbKvSpe2V4TdPTBueAQKSFZ+oJfVWCU8Xp96K3MvWhNVW7AeHOrA
 OYQyWnP0e5Wo7SV08nQ1K9W9RhrbGHkNR3655H/iN56Vg2fNX0CSubK3ZEIR6OhlRDoDYt
 KJKHbF65mcDkKP/xh6xs9u6/FiQfXz0=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-619-MOqJ_AOdMuCA7m9jfjggzA-1; Tue, 8 Dec 2026 13:16:54 +0000
X-MC-Unique: MOqJ_AOdMuCA7m9jfjggzA-1
X-Mimecast-MFC-AGG-ID: MOqJ_AOdMuCA7m9jfjggzA_1796735813
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4923b9fdd43so3204188f8f.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 05:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796735813; x=1797340613; darn=nongnu.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1HwzsfQuOvYHgb2TeY27c13HNKOzVuBLVPQjGSB/kFM=;
 b=i+DqpWAsKNPDUe4mC3qzboq8Ruv/iMz4XAoN0VRSL01J4vnxrpG2/cCVP62sBSahXi
 m7i+XY7LODyKfeJWssLg7eHK3ecsuf1dtAMG4PHvfjcnWDR5/+V4skBSEFd+mt2joXGe
 WLqkStUy1tZVv+gwkPfFqqka2AhNBYn7YPrXm475qJrWScJ23rAU5pczzazLZI7aeL4A
 xL5jg8qIj5uQHaxxFxMVh0P4+0LCf/BZYBMN+Ng6RZ8suypbil0E/jzCu6x/fUWbeO9/
 AM96jdRr+CINbM7xokputrMJgf+rjl54VeSKGm29u996+JmiyDKv0LKjLYlm05E51K2q
 zxqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796735813; x=1797340613;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1HwzsfQuOvYHgb2TeY27c13HNKOzVuBLVPQjGSB/kFM=;
 b=zk4ETj/kbhu6EslUNWXKfbBy+Fz44kluqKzxYpMjNVEq3NqdkyYYoh7RMTMoxxNn2Q
 3MPxT7fYbgfVjCxRoXlbzAsia7t62pY3mAy41gHyzDEGGbjq45aoksuXcAnMUFOIpd+H
 4dPAThpZNeokZvAKCIbTGNit409/Hhi7p3rANosjsVWGiC+0Ddg3anqOkJLpJxe0JDvm
 qVtxyd1GRi1zlM7DDlLTp9GqeZdc5zjcVMqNBPba44gCd00Kmk9Lmz3e6U3xOfpqb7zA
 RaPucG34dGnbw7IAtmACOiKyJceiC91vqw80CiqlrsaBjGRLZJxcNHAEiLEIBS4PpyrB
 2UfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGv3857JQ38GOk4Am7iDMomIxBDPVEP4Dwd/aDi6kpHVI4vw1vnh7/oIzt+CIWnBz1kEkAk1y4CejYi@nongnu.org
X-Gm-Message-State: APuU4Z/mA8lJV0QuNxC8uxImRnbreA0Y6nZEWsAqKRonXSjiimdLgnVE
 xt3joMwIQFpEHg+ypS/q+YX5WkoqZhsvtwiW+TZVgs8gRs76uPC9Ev9ohq7TJ/VZimkNPNX6/VZ
 /llVaoGCUQQ88Xh1UFZtuV5GsClqRmweM/8ExM+dEhNx8PMYGr++NzSrn
X-Gm-Gg: AZFdTZc1oDkfZrpqTEUnrgzSWn7XPEhZIXTlDj0smRqMyAid21M3KqcU5GEwIbbHF/l
 kjxeoroeoFVQlzEGMlQbV2d2mwEuz2dl1nBRJQwpWHGmRDq0ZHrG8TqEbr8Iq1p0Tfcun24mExf
 CarFQMDraItdzKnopD0LHqqGmM/ziaNcHlRTI/jp0ft48b9L2MfSXiXtGI8S7TVHBYAetLy8T2u
 JQkxKSWx9IIzccvf6Vvdy2pFA1mzb0+hGYH23b9VS1Cu7iT5sysERarWc29Z34KZzO7IcrWOiwa
 rWmjRvlVt9OacrtEp1uBWy7j1nyMntEl5O05AoxKpDibGo2CPURdZA5ZbiVevY1sCAxr8nNwuox
 vqHtS+SOEw3qQOgr2nWKZIQyMsPKdcNLIkKa/GfntcqRM9ij5X4jOksJJxmo4pHoE3iOU9Dlbxv
 jNXkqDcZhYvpq6G23RIt6vyqp8UnLfc0BpcqVG/TzPKreGNoTw+X2Vc4V1BtwkarvOqhI=
X-Received: by 2002:a05:600c:8518:b0:4bb:aa4f:c01d with SMTP id
 5b1f17b1804b1-4bbeb6ca529mr259782795e9.1.1796735813198; 
 Tue, 08 Dec 2026 05:16:53 -0800 (PST)
X-Received: by 2002:a05:600c:8518:b0:4bb:aa4f:c01d with SMTP id
 5b1f17b1804b1-4bbeb6ca529mr259782395e9.1.1796735812818; 
 Tue, 08 Dec 2026 05:16:52 -0800 (PST)
Received: from ?IPv6:2a02:3100:5e7d:fb02::a19?
 (dynamic-2a02-3100-5e7d-fb02-0000-0000-0000-0a19.310.pool.telefonica.de.
 [2a02:3100:5e7d:fb02::a19]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bc9b05sm81377215e9.7.2026.12.08.05.16.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 05:16:51 -0800 (PST)
Message-ID: <32ce4aa92a0e12800fd8095bb24f2eb9555ea0dd.camel@redhat.com>
Subject: Re: [PATCH v5 2/2] qga: Add guest-get-driver-services command for
 Windows
From: Felix Matouschek <fmatousc@redhat.com>
To: Elizabeth Ashurov <eashurov@redhat.com>, qemu-devel@nongnu.org
Cc: kkostiuk@redhat.com, michael.roth@amd.com, dholler@redhat.com, 
 armbru@redhat.com, fdeutsch@redhat.com, yvugenfi@redhat.com,
 kramdoss@redhat.com
Date: Tue, 08 Dec 2026 14:16:50 +0100
In-Reply-To: <20261119072437.1418565-3-eashurov@redhat.com>
References: <20261119072437.1418565-1-eashurov@redhat.com>
 <20261119072437.1418565-3-eashurov@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=170.10.133.124; envelope-from=fmatousc@redhat.com;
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 19, 2026 at 09:24:37AM +0200, Elizabeth Ashurov wrote:
[...]
> +    windows_dir_len =3D GetWindowsDirectoryW(windows_dir,
> +                                            ARRAY_SIZE(windows_dir));

GetWindowsDirectoryW -> GetSystemWindowsDirectoryW?

[...]
> +    path_len =3D wcslen(expanded);
> +    start =3D expanded;
> +    while (*start =3D=3D L'\\' || *start =3D=3D L'/') {

A leading '\\' is already returned above, so only '/' can get here?

[...]
> +    if (config->lpBinaryPathName =3D=3D NULL ||
> +        config->lpBinaryPathName[0] =3D=3D L'\0') {
> +        goto out;
> +    }

Should an empty lpBinaryPathName fall back to System32\drivers\<name>.sys?

[...]
> +            if (services_returned =3D=3D 0) {
> +                error_setg(errp, "driver service enumeration made no "
> +                           "progress (buffer needs %lu bytes)", bytes_ne=
eded);
> +                goto out;
> +            }

Grow buffer to bytes_needed and retry instead of erroring out?

[...]
> +    return head;
> +}
> +
> +

nit: double blank line.

[...]
> -  qga_libs +=3D ['-lws2_32', '-lwinmm', '-lpowrprof', '-lwtsapi32', '-lw=
ininet',
> -               '-liphlpapi', '-lnetapi32',
> -               '-lsetupapi', '-lcfgmgr32', '-luserenv', '-lpdh' ]
> +  qga_libs +=3D ['-lws2_32', '-lwinmm', '-lpowrprof', '-lwtsapi32',
> +               '-lwininet', '-liphlpapi', '-lnetapi32', '-lsetupapi',
> +               '-lcfgmgr32', '-luserenv', '-lpdh', '-lversion' ]

nit: just append '-lversion' and keep the reflow out of this patch?

[...]
> +##
> +# @GuestDriverServiceStatus:

nit: put GuestDriverServiceStatus and GuestDriverService after
guest-get-driver-packages, so the package and service definitions don't
interleave?


