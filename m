Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E40B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNHZ9uKv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdfMk-0007fC-Ij; Tue, 15 Dec 2026 22:07:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdfMa-0007XR-Hi
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 22:07:38 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdfMV-0005pO-Or
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 22:07:30 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f4f5bf835dso10963175ad.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 19:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797390444; x=1797995244; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VR4dsNhrEiMCHOKzNoU5FNCsbyMgj+l+Ya9n5AuO+1s=;
 b=qNHZ9uKvN0HckdaeN23YNqw53QMkGcaqnk1qKxFxSzlkFtvxv2uYUprgGyjlsNfgb9
 63pGRHMytPeQgsxc6kTRoP8FABtuYjn0PT+RpkpvWQccLQX82pLKMN3ZiaTiRjBenbDh
 T5kOkLMhogWvJ1RbScIYzfW5v1jT0/34usnuWTBot60Z7v+BRgfUCVSzJTPf5ltiM/s1
 Am/uVOtVwa+m4AoaTPLterVi3IO43hwCObqI3dSec9BVE8tUGjeVbZ0LhSYP4TQl2vPj
 R81LQak9Lf5E0zk0Lbz7dYHwF/Y92uDGcMFGhbf/pkw9k6tUVPLvaYzjM5xf0EgIilKz
 NFhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797390444; x=1797995244;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VR4dsNhrEiMCHOKzNoU5FNCsbyMgj+l+Ya9n5AuO+1s=;
 b=ekv9eui3m+lmXschx+VPftu2vtmralzF+k3HFAVgqu988XpG8jgLRcPDc1/O9xHiW3
 4LHuGSoihnraZDd+4oSXz45HHFYJDwmVWy8mRn7MkYUJ9JdSy0sKvAA/xJXwfi2/vgRm
 19DBLzrr2orMi4vMpHkPqv3qa+Ip6mX5bUrKIGOS5aIt9SsxzcT/mXKfbj6M0aTGi85/
 jhKvW4tl6c6xbxHFpIxrHXC/Or3qyLe4n5/6nBK9AE2rG9P1sxc6aIfNTi9YsTZ2ltHQ
 2DZlSSwf+t9wVuX+/8PCk/vFRN5tBDRcVk/YrPp4Fg4XKJi1X/fIfW/Gg+3k79I+KYwY
 vHiA==
X-Forwarded-Encrypted: i=1;
 AL+hErEzBAwcNr2iCzqnt3dIQ9+oGvlzu81W+KUreCKvisFg0fEoAlJmz0jkB6L22veG9NE9zwnNiujvmQ4/@nongnu.org
X-Gm-Message-State: AB4q+uG44xw4L6BbO/Dg29z0Wf6zYKHCKkJGCPiS7iG7K2RY9qQuGpib
 KcduLd67oXeIIUb3fQSf+7Q2poChtUuLIDviVDawUI9cAnIf4s4yRWKW
X-Gm-Gg: AZFdTZe5uR2CP35uo/mUN4OMg3C2WlQ6W5TWCCdlRbIazJchg7/iE15pSNXtnhtNoxb
 O2/WdxBfNlFXDlRWBQDG5M5b4mIsESg56ZEzbMcdG4DDZZgGzJFSMega5O5GKgh+Koj0AGXgaT5
 uOx0kYLk50d+2qIW7B7L+WRgkvlS5yqHGGLJmMcx5G5LrQZmphkL7Dr0I6ZPhOl1Xi+yOyPdBTw
 yxVXbSIx+nVAqFy0xotXaiu1BR5DO5T7+wmd7Fn2VExbqKtKZOLFBLkbeQu2Pf52pSWtHkBbYI7
 MAH08m/oUasCVZYQMqtvltsgkpkA9WBVLRJLxMvB3xe2T8BHkrSODqEnvxqfS3NBLwqJ0b01Uoa
 BsW6+g477r27tMeQVSyOCe1orBRsKywQg5P/xD7GQaWcWFq9wDZewB+HVfve1d42Q86u0OW33rF
 FUmY8w3GLzJUydeJup7jjW3jvzj0m0Z7uHqX49fmjQKf+lfsqMtTEHstBY2SWMOX0Cpk11BYs/S
 eWJPHCr7flWulaEH05NT5k4wYXGe5133gpHBaRpgre6yr0DcpOdEZyOlIw/TT4Hs2qDJeaG423g
 8KpduAWR8+BH67gPRItwpR27CX9Fm+97pWS6NmuuD7Dtc8xB
X-Received: by 2002:a17:903:1a26:b0:2f0:3647:6224 with SMTP id
 d9443c01a7336-2f51f2df5d9mr9328165ad.61.1797390443493; 
 Tue, 15 Dec 2026 19:07:23 -0800 (PST)
Received: from [127.0.1.1] ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509cc6a99sm32981865ad.60.2026.12.15.19.07.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 19:07:23 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: Helge Deller <deller@gmx.de>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, Laurent Vivier <laurent@vivier.eu>, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, Alex Bennée <alex.bennee@linaro.org>, TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] linux-user: align target_time64_t like a pair of longs
Date: Wed, 16 Dec 2026 03:07:20 +0000
Message-ID: <179739044048.1752905.1713395200062457528@gmail.com>
In-Reply-To: <60cdb193-56f9-4558-9bf8-40c2d246a85a@gmx.de>
References: <20261215145809.1172873-1-takano32@gmail.com>
 <CAFEAcA-hd6nNyMp54Ae2kxSMc6OcDxvYw6UDxRQNq96XO3HvbQ@mail.gmail.com>
 <4d7274d3-e513-420d-b0d5-e1aeb5305955@gmx.de>
 <CAFEAcA81naW_DUqKesgepLU1z4h4xtyhHRojurk2SSagQrmigg@mail.gmail.com>
 <c1cc7688-5784-436d-91d8-9044782ce91c@gmx.de>
 <60cdb193-56f9-4558-9bf8-40c2d246a85a@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: kpatch-send.py
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=takano32@gmail.com; helo=mail-pl1-x62b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Helge,

thanks for clearing that up, and for taking the comment to the kernel
side.  Then v2 stands as it is; I have left the m68k word order alone, as
you suggest.

TAKANO


