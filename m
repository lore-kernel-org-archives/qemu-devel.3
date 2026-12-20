Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F21606A32F
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 17:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=d08+eXkt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfL6f-0005US-2t; Sun, 20 Dec 2026 12:54:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xfL6X-0005Hp-Jv
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:53:55 -0500
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xfL6V-00027u-Lc
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:53:53 -0500
DKIM2-Signature: i=1; m=1; t=1797789230; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:puChV222EWOUv3Db1jde/zKa+zOM
 IE3OF6lsi5D28UsDOd/+SbnIhMmpSQD+XqvhcHW//HjX36a51afWfStmBFCstXwpam1WynO0bD1
 r/6mIJIG93FSGpw9YrmY12AHys2UVq9xfxsszyKjv6CM1hk5mGdYfQaNoMHIkpWJrKusgJjfoi+
 E9e3CtlFQhQiYDG4OOyoBnyD4/zG2lBDyqi+cg70QNMfLwTwJVlOD1XN16A8x5PjiDPGt6XB8+I
 5tJ/jvpy3acz52/vBFhLeo6lXV8LfYqYpBEEGkU/GWdEi6Sh0WGyfC1Q1lmPxAhmyCPojPojYtc
 UKjJswCQqB4T4g==;
Message-Instance: m=1; h=sha256: oduGfReCN8toHZlnsI+LKsLl1Z4kMU0uhTQ2zsMhjZM=:
 PTogzPaN9cxs76o0FgPErN8Im8UJeL848+CGfN+hDhE=, sha512:
 wqZNqfOeP9Fizd4CdAi+lHuJ8ygKY7Sh4lzA0otwURvpuErHcqlXRhw3BbK8fzizeR36qn/7UXDwVG5L0IIUGg==:
 uZp+8Z6cMvkEMG9ZTQFDLDEYUPXmBc9tgZ00xl45Mq+SzPhRzbtKUEg6j8g8r96F8jPZYk7eseIgCVzaQ9eKfQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797789229; x=1798394029; i=deller@gmx.de;
 bh=GEmgo52p1vfQd7htLA8i6+RLIP21ByRTi4cnzU/qIfU=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=d08+eXktgHRLab1Nvtg2ikr8UAyPtSS4DhDeGsbMvs4dt6g/G3x+uXESMsk2sE1T
 mdOS0455YRt0XiaIwIt9JEQS0Wvj53ZiJI6Hct8H7gKE6QYsdvm+0RLPwO10J1lqU
 Ud42sFqNA+7X3BRieeLNcrBkriGVdEmEoq7LeXPaLmNSMuaHh9+J3716fiQ3Lvcjk
 gWWtwADihH5Vg7dU1IPoXaRo9EhmmSVttpyKEYK7TTIyM+GuUKDiXvOcwEfwHgtyH
 /tSfH8YDhq1fHia1F5htwea2Q+RX3v08hJf455NmdNn+lbwJdGjyMi1WtL/1HCLyb
 GoNGYjTw9spbRd4DyA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MkYXm-1y5MVn0tmo-00bpxO; Sun, 20
 Dec 2026 18:53:49 +0100
Message-ID: <1808464b-fab4-4117-aeb5-80f7b03995be@gmx.de>
Date: Sun, 20 Dec 2026 18:53:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] linux-user: zero-length checks in mprotect and
 mremap, and *_STAT_ANY
To: TAKANO Mitsuhiro <takano32@gmail.com>, qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261215145511.1169613-2-takano32@gmail.com>
 <20261220164405.472904-1-takano32@gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261220164405.472904-1-takano32@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:sx/nJo1ZErc62ep2A3N4ahSZvRujlGC1qEXs7+ZXR03Vh+2kCTa
 qu6wJbRJgGf8o2NpK5sDk2Yc3ha9D2tjAS9Q/sv8qFosv0G0mZxnDkvzgKYkUm9z4s3dr01
 ulQlv1gNeNiNXDtBza9rnsKN2z6Ze7CiWgI/h7VphQ/yOJfFam9MES06WQ0NWjeiLgJbNJv
 ol9n7PLqilKZOswNLmtrw==
UI-OutboundReport: notjunk:1;M01:P0:ZOpesudpI6A=;SBZcuWZk2KHNcJeC4vlkm7FIYh5
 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
 Y2moA+63JlRGGzvVy3MZIdz/
Received-SPF: pass client-ip=212.227.17.21; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H2=-0.01, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 17:44, TAKANO Mitsuhiro wrote:
> Helge reported that the staging merge of the linux-user pull failed the
> tcg tests on or1k and hexagon:
>=20
>    https://gitlab.com/qemu-project/qemu/-/jobs/19154845951
>    https://gitlab.com/qemu-project/qemu/-/jobs/19154800009
>    https://gitlab.com/qemu-project/qemu/-/jobs/19154797352
>    https://gitlab.com/qemu-project/qemu/-/jobs/19154640750
> [...]
> The series is based on master (e3245deb0de) and replaces the four
> patches with the same subjects in the linux-user pull.
>=20
> TAKANO Mitsuhiro (4):
>    linux-user: reject a zero length after page rounding in mprotect
>    linux-user: return EINVAL when mremap's new_size rounds to zero
>    linux-user: check mremap's new_size against the host page size too
>    linux-user: add SEM_STAT_ANY, MSG_STAT_ANY and SHM_STAT_ANY
I've just updated the patches and send out a new v3 pull request.
Thank you, Mitsuhiro!

Helge

