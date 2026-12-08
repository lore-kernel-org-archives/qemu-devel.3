Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E907606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zjK3TCA5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xarMz-0006bP-4W; Tue, 08 Dec 2026 04:20:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xarMt-0006ak-8R
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 04:20:16 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xarMr-0004Pg-En
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 04:20:14 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso41442615e9.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 01:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796721611; x=1797326411; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qz/9J3uCS3GtonDVjk88pD7HLsVjNsJuE6fvUtUzXG8=;
 b=zjK3TCA57zjj+Z1IX1c/95/kP1qQsb2MGVkSZU9nBZb5IbC/KX8+kkdVUaT88D7hfo
 C+Xh2P1iQoYpmOZm7oppxN8r4YOaBSVJY5sNCn9n+Abs+XjsObqk9MTh7+EX666fN8VA
 nPTmBsbm0KAL7U3Hwgsbll5aJ4NDHR8NtGqxnfcipUkCRzDeArX4yozIjItBcHm/aS0/
 TjB/qv08NTUncBuecCD4T+YLhRanxZ7nDwUug9d+/ZLZlYujmFWWCwNuTjRM1GLdWjCW
 4JSL1xWkOYZv8XNdR28hRoGB8zZpTlSW6yuqdgYIQQ3L2sGSr7c8JHJIPlKb2aEkDYcW
 KYOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796721611; x=1797326411;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qz/9J3uCS3GtonDVjk88pD7HLsVjNsJuE6fvUtUzXG8=;
 b=sMa4vHR27mpFQo4ZB30kVqUGiC8tAo076h9lPqhNWW3+z0dt/tV2UV7Q64Xvg0Mlsv
 2L5aqLfC0m5wgnjVzVR5rA2iH4oYtX6BBPOKqQDzj1uacGGQe42LX4LpEz4wxniYXvz0
 cGpsuYKFjexBSMewXeBuca15lSg2D8AdZXR22nCxveuXHhcrvRpcLxdcJozhT/T+SzIO
 OJBGKG6jHw74ImNQOrmqV8S7p4fGkl5GSeA0rkE04UfBhK6LLA+nF0zgZvAnsa+0h+g6
 2aCkkFXOl6mQXfiJTOQJ6AZfYLxxlTUvapsHoWlvwyCrrDiqY847f/I3/SHcKZ5N8ZWu
 a/Kw==
X-Forwarded-Encrypted: i=1;
 AL+hErHMxbBdsBSay90rPzEilEdA1F3xrLZSWF8UAk13w0MQhGwSQeE1pSgOnGsFPpjvhRJEPLgmtu8A8x13@nongnu.org
X-Gm-Message-State: APuU4Z/YthT1tY+BTIA1zVObwe5qqHdoG7Pp/8mhJ4pb3VQL864HfU1i
 0Xca5H2xvfHIk9AwEz+CxOXV3lc8af38GTq7Vv4gcA6jbMxqOzkgfiBxD+8mmJ9R6nY=
X-Gm-Gg: AZFdTZfiAQ8KDxfc1wjDxeAb1iCw3ysS6lvbb0Czk2xM7aJHdmLVuM7rG9hIDhDN1Ez
 UQzyX2iMseRAjwZqs+7RldE9Y40MD3iKa3IvSOpBDN8CuzkADck02VHk8YlmMrzIw5XZg3oUBEJ
 G0AzzcedlJZSKddeSMzZqTWmYbXwpyriomjWb185VDAq2IQlSKAI/RP5If4zm5z7j6o/d423I9K
 crmmtftEWGTvjIbMpzZME4e4JtXYGbrW0eaaPL3qK5C4TnuWbyZLpdVFpMx4N9aadU9jx+oU0L5
 ZcTlFnnMDtdWGZfP8zwMCL9ypRDDH0+fxETvC2lVopKFuFyzXJ52N5Uzzdlu7l8lLnI2isw7oXI
 uiSl4KjBEkgAHMLdMl4a1h/Zp/du7f4QfP8OItA16WB8CfTkPW7KjmVMgxu5cEGLe8bIQNo1s3H
 9zwz/95jKVbR8oOUySBV/AgwwM5BpeKsmzW6UzMDEZIokk9Igd/DmvdTQrlRUSxAx6xWW/Tll+t
 RpqOrp/ZQ9afClvE45FOcr/BWGAtQizYE3K0ZP3TFh9iaDrH97G5/bQU97yvL/1x3UI5m3f2o78
 W6XESl8JFqgkh2LWxpUqfoJxKZFZ
X-Received: by 2002:a05:600c:a4d:b0:4ac:86c9:b09c with SMTP id
 5b1f17b1804b1-4bbeb8cafa2mr269002375e9.13.1796721611314; 
 Tue, 08 Dec 2026 01:20:11 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc078a2affsm38140825e9.0.2026.12.08.01.20.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 01:20:10 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 79D5B5F8DC;
 Tue, 08 Dec 2026 09:20:08 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Albert Esteve <aesteve@redhat.com>, Alberto Faria <afaria@redhat.com>,
 Alessandro Di Federico <ale@rev.ng>, Alistair Francis
 <alistair.francis@wdc.com>, Anton Johansson <anjo@rev.ng>, Markus
 Armbruster <armbru@redhat.com>, Brian Cain <bcain@quicinc.com>, "Daniel P.
 Berrange" <berrange@redhat.com>, Chao Peng <chao.p.peng@linux.intel.com>,
 cjia@nvidia.com, =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>, Chris
 Wedgwood <cw@f00f.org>, dbarboza@qti.qualcomm.com, Demi Marie Obenour
 <demiobenour@gmail.com>, dhedde@kalrayinc.com, Eric Blake
 <eblake@redhat.com>, eblot@rivosinc.com, "Edgar E. Iglesias"
 <edgar.iglesias@gmail.com>, Eduardo Habkost <eduardo@habkost.net>, Elena
 Ufimtseva <elena.ufimtseva@oracle.com>, Auger Eric
 <eric.auger@redhat.com>, felipe@nutanix.com, helge.deller@googlemail.com,
 Alyssa Ross <hi@alyssa.is>, iggy@theiggy.com, Warner Losh
 <imp@bsdimp.com>, jacob.oursland@gmail.com, Jan Kiszka
 <jan.kiszka@web.de>, Jason Gunthorpe <jgg@nvidia.com>,
 jidong.xiao@gmail.com, Jim Shu <jim.shu@sifive.com>, Joao Martins
 <joao.m.martins@oracle.com>, Konrad Rzeszutek Wilk
 <konrad.wilk@oracle.com>, Luc Michel <luc@lmichel.fr>, Manos Pitsidianakis
 <manos.pitsidianakis@linaro.org>, =?utf-8?Q?Marc-Andr=C3=A9?= Lureau
 <marcandre.lureau@gmail.com>, matthieu@minio.io, Max Chou
 <max.chou@sifive.com>, Mark Burton <mburton@qti.qualcomm.com>, "Ho,
 Nelson" <nelson.ho@windriver.com>, Paul Walmsley
 <paul.walmsley@sifive.com>, Paolo Bonzini <pbonzini@redhat.com>, Peter
 Maydell <peter.maydell@linaro.org>, QEMU Developers
 <qemu-devel@nongnu.org>, Roberto Campesato <rbc@meta.com>, Richard
 Henderson <richard.henderson@linaro.org>, Shameerali Kolothum Thodi
 <shameerali.kolothum.thodi@huawei.com>, Bernhard Beschow
 <shentey@gmail.com>, Stefan Hajnoczi <stefanha@gmail.com>, Thomas Huth
 <thuth@redhat.com>, utsingh@redhat.com, Wei Wang <wei.w.wang@intel.com>,
 z.huo@139.com, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 zwu.kernel@gmail.com
Subject: KVM/QEMU community call agenda items for today?
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Tue, 08 Dec 2026 09:20:08 +0000
Message-ID: <87a4mgp1rr.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32f.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SORTED_RECIPS=2.499, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi,

The KVM/QEMU community call is at:

https://meet.jit.si/kvmcallmeeting
@
08/12/2026 14:00 UTC

Are there any agenda items for the sync-up?

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

