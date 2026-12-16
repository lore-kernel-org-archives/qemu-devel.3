Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CFC606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IB2vcYb4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdraN-0004bR-0g; Wed, 16 Dec 2026 11:10:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdra4-0004ZX-Ld
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:10:18 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdrZz-0008Lm-Dd
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:10:12 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-680b4095ddaso256482d50.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 08:10:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437410; cv=none;
 d=google.com; s=arc-20260327;
 b=R13M/tYrbIDNqM+Rka7oJKfB23/WYfVpoDIFEmuZakElJvChqDaiH6l51Iea6XkLDw
 zuh1N+tRCZGZh8kQccoZ+1y8mntAIC0ONFqYPKy9WfpePFHX8XG5eAB4xtzdyl7ODbW/
 v2IdGzFb/esPiGOr5bQf/UZxmnAsTvqZ+msGFfmRAuyyJewtb/4d+NkxYS8VxxBznM3z
 MwwLEr/GRH7aCze4tttlVWxtIdyQv03JimGOVDk6n5iFUnOJ/QxFVolh7XbWbB7/mrj6
 nFF0YlGQ/zERz1zNQ+pd0PPBEBgCgo9wGjd8zJx4OhoecCLRn8rPv9xVn0jw86067Gv5
 oIJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=oa2fFO5l8G9jjLkxWZrURsUggDNnfD+sbQpKmeUgZ+I=;
 fh=+JnjGSily9RjyghhTbhRVC0M/Ss3wwW7SrIhiuR+aoQ=;
 b=QSYtKQUwC5xxGeLOqrb497FN/GxJbFr7lOiw2cIudH7R0Gzqur0Xt1JiCWd6PSatGd
 35bFoSKalTgfwhZcnlXEcrnKXi6QO1PGURlzU4cGRGj+61gEQpCdU0QHuvnTKXeZCKc8
 gNxkpMgl42atsTaQ+eYvZhzclF2v/LPo6JFVFlh3ZXJUKIPZXVwdfPtatFsNGU0+zNgR
 xzs4QCj4OTatla4TKP77f0ydMW+E7fxXmLrmZ0pVWLMkve+5N9scPHjW2/18kxBuWLuM
 mPf3hfEY3T0KKZrhK0SoUrUfMXFBZcT9ecE0an+bBnNGnFB/RPpGDgtXeDnfQHlaVM94
 /juA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797437410; x=1798042210; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oa2fFO5l8G9jjLkxWZrURsUggDNnfD+sbQpKmeUgZ+I=;
 b=IB2vcYb4mnwYNhg4iJFlitG9YW+zMCl7T0/9uG5yhyIr4QvVWz7m47oqmwQvbLBoNM
 HmTczu2wv/GS8EmCBvXg0sPQER8WxuLfgbU89y5fCV9EE9c9jJCOntGV7bFc3luUvfiL
 UTG++sN2yjcXqoDK+sshx3r0ecm+O8CDWIJ5iWRgr6wUP9t354odTAmsLgQv3+yOWVuo
 dCrwBKnwxTwZlIEp3RsjF8suxNk73H8Ibh1FzODV2R26geTLeABfLfNNADbtKPFL7sqq
 HbzayWCVYTm17fhCqo3MrDbw+IfM8uywMJbRurApisA5zzaXR51koB27a5DcVESQb2sN
 aUVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797437410; x=1798042210;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oa2fFO5l8G9jjLkxWZrURsUggDNnfD+sbQpKmeUgZ+I=;
 b=BJpTJ2JI0OAM7YwZ7cdHztz7ltZbVBn6gJOgswAYFzIdBNra0jZCQG/0Zz206q1avz
 hvthBpnd0Bqs9M/c6ePLfXLsB/LLFag5EwtoombjMcVF9a5dtp3BtNLRHMQJFdsrqU0w
 KFJv20CsCsncfDunXB5kZv+Gy7gY6kRi7saypexdNuscjPhsC3ZNztK44y18yiz4Qtaf
 t2TZ1Fc5AIlnTYN+Yxm56lOOGIntBg+TpUlSQW56wgEehqxaMnHrDj+LYuE3xNaIlh/K
 0ZMycqf8hsqp2O+4NWCDml0tPlv5tes65dVajB6megkf/f/ZGryQEWQJ4F1u4BDxPP7R
 7SYw==
X-Gm-Message-State: AB4q+uHe97HLamerUGcjYZaXYu0HMdCqWsORBHGiqVDZ398Lbh3zQ22Q
 h+cRsNIwkFrWX06xWmhOv043Prov3jHOhaSOVestocX58xf4OcsK6WsATNnGuVpGKYP+K8nES/T
 q6KopvWUEBxJM74N48N9Yc02cZfi2iNczJlHMTomayQ==
X-Gm-Gg: AZFdTZf93iKZV/Q1cTtZkGdv8WlnLha/JmzjbbCH4Q5VyapYzjDo/2LfOA+lsaEKmzA
 hjuVHXjBzg/Al9aJIVbckDd/QMJXd2hcl+iMakyn1M4URBYMExcUu4fhSlDZrV2yhiIeTfJSvzh
 bjNv5z9RauwXYX0G5RuT17XKrC/i1RGBSq8XZSy9eFmu8Po5Opeuh0m4SYaMgiyc6/s5Go3a1zn
 68zio1hgEwFYExKREWPkfsjeLs1AAAMa3z4A7Jyv/mwOYrUlZ3Ztdm6VnXhI1dpcZy+vCDa6fhR
 RnhdiTg1ir8Z+1vmhBugdgL2YviXWWGh5vw/WDvPLiVqrywwS7KDIe4Le3FTgJQIhivH/NT/tE0
 nyGMu8oK9gEjilq2z2GrVDmlDWflDnqyLOzqlee45OJSRqa19/Bd1RKSs9CwN0JH/sp+iKzJTxW
 QzTBvkqnNKbaCBv5NIwmZTvx0s54SENM/RZknxs735Wg==
X-Received: by 2002:a05:690e:1907:b0:676:eb57:bba6 with SMTP id
 956f58d0204a3-680a5a41808mr1047550d50.58.1797437409509; Wed, 16 Dec 2026
 08:10:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261216092621-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261216092621-mutt-send-email-mst@kernel.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 16 Dec 2026 16:09:57 +0000
X-Gm-Features: Aa3M54ob0WB28i8bHOP1XguWm1OJkoItfFAComSE6HlYJcAVInycbChJStN1VUQ
Message-ID: <CAFEAcA_TiKrD9gHQkQuDcpo7LhmebRZGs+Y+uqn7kp2caYvaUg@mail.gmail.com>
Subject: Re: [PATCH 00/15] pci: Forbid self-eject,
 self-reset via MemRentrancyGuard
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On Wed, 16 Dec 2026 at 14:29, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> On Tue, Dec 15, 2026 at 07:06:12PM +0000, Peter Maydell wrote:
> > This series extends our use of reentrancy guards to close some classes
> > of bugs (which have been reported multiple times over by different
> > reporters for different devices). Specifically, at the moment it is
> > possible for a device to be programmed to do DMA to its own PCIe root
> > port control registers, triggering either a hot-unplug (unrealize) or
> > a device reset.
>
> I am not sure this closes all reset paths btw.
> What about FLR for example? Device specific resets like virtio
> status register?
>
> I am not saying they are problems but they are not all
> closed are they?

Yeah, there are some other classes of similar things (you can
find some of them in the bug tracker). I think that the basic
principle of "make those places check the reentrancy guard"
will likely apply also; but I thought it would be easier to
review by starting with what we have in this series, and
then doing the "check here also to close off this extra class
of problems" patches once these have been reviewed and landed.

thanks
-- PMM

