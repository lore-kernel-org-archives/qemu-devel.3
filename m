Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B650B606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=livius-net.20260707.gappssmtp.com header.i=@livius-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dIOw8dSp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdZkG-0005a0-37; Tue, 15 Dec 2026 16:07:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ilg@livius.net>) id 1xdZkE-0005Zb-29
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:07:34 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ilg@livius.net>) id 1xdZkC-0004JM-H6
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:07:33 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso822159f8f.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 13:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=livius-net.20260707.gappssmtp.com; s=20260707; t=1797368850; x=1797973650;
 darn=nongnu.org; 
 h=to:date:message-id:subject:mime-version:content-transfer-encoding
 :content-type:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CiA6FkpH1UndpkrTfW+Tc5aUPWRhhU/xJVT/+UIsRJ8=;
 b=dIOw8dSpKfRLZD+yr0G3BHMkv/0SFMILWOIVllaRitnQZSt2oeiopCIwCbRpBKCpYS
 X/qEgouK7knErKbG45Paa/13PCFRFOaTE2Vq8EdyYtTB7bO1UxZyUrTZgGx5yVry0bdY
 YNkNxTB/5WeF1B0v6j2ZLzVxsyBoivK6F4fv9HGeoailyDGdZL6fKHN3W9EZFSzC0yXh
 Ptxv+WsK1JBUeCTBLSY3OXN3uYF4I/+ukWgTPQa99HjSiTBHkOz41T5D8ZsBRtmog31H
 7A2xw+pYgFc/vREtnFbVQiASpJLnkaZKZrpEquzPGKyhSlmettuoKbjvyHnZV+opKhHG
 stIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797368850; x=1797973650;
 h=to:date:message-id:subject:mime-version:content-transfer-encoding
 :content-type:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CiA6FkpH1UndpkrTfW+Tc5aUPWRhhU/xJVT/+UIsRJ8=;
 b=gvEAg24MByZGRlPKzwX34dqyImHDTw627xcgVSPaRNWd6QTjk2cUbnF3cD/CssfzMs
 hnoVOGwa74LNtIWCH54ZPukA0MinfzwVp4YKE4BDcu/peSM2boEqQbp+Dpv+HB+lAg6R
 xk/lQGzrsuFtdn0YKnJTwJFmc+IfWtCaISc2/LNx5rz20rzQd6FoxESQSAxblPvAtfgY
 J9lHSym0OUTK5sayIfY1swEbE8ntnomUB/8DVN5KFgMfcXWFCRQ9DtS0tTKfLeQmRzls
 0m9/876/QoXP9WZc1XbjgvA3mBc6u2m9vPgkvt3AN92uBXtx6phj07CVyX3RHQg6MVEH
 zTMg==
X-Gm-Message-State: AB4q+uH3Wno9lylolM3gwSvpT9SyX1PduAyV+G9B6yOZTL6jI6oMBj6u
 vBiJLAZk6FbDWTcCj6XF2koSC9k9ISP0sPgRLHpHPG/OeSiPfbEWaJi7g5zh3F5QmZT+cEOefhZ
 vbcyQMlo=
X-Gm-Gg: AZFdTZd6sYLBKDZae2tw4/a4oga3oQCvzojwpvvPzBW5mYT2Pkbjtk3W/NDKzd2syh1
 wGHeh5s4fZb5ko+qp3fjYbzyBV1M9NeeK7LVVTKWahdPcePN21aljmRIOnueGlTXSqEp6Wb3Z3x
 AU0NI4Hq+oxCxUJI93n4m8MZ8t2RnO2eWqOVzTVva6s8A3Ds1TyLGcwz3Lz60KR+xycxBzVvPtg
 J53xqfFRg/0vC/yLCGchpeJ0R9ksp1sbFqSD69sWKXwTSl1znLTaBio94pRdbQnOPmjqeb3zW5T
 uEi2T/yknHD+vd6Az7DDPIAeQMD7gVrL5fVmxnqxFPsR7nY5FovRwvNcrokPXP4BO3yOQrsfNB0
 miExl9b9P9o3ROwexuPJ3qbTleKT6r29hSl75ZU4yJAIHvb26YT0cReb+elDTR29f9Q2A823Kvp
 BeDaXh5VuNkijkfXdo/8o+YmRWJK7qJc8GqfmCd1ylf86MmcnU6/KogPZ7N2g7xXcON+qsc48RU
 1wzL+Xa0rz956PZ1ZgmjmXg/gncAoHSi4xrnzshNEGOJpAatpw1YG6C8zKXva9AXfyCs5MIl25D
 5/H5390ia3xd64G4wQJxbdHS9B6TmFKEewnylhaC3VQuBt4lx2dYy23v
X-Received: by 2002:a05:6000:180c:b0:4dd:387e:6286 with SMTP id
 ffacd0b85a97d-4ea835c1f1bmr99580f8f.20.1797368849671; 
 Tue, 15 Dec 2026 13:07:29 -0800 (PST)
Received: from smtpclient.apple ([5.12.108.79])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea554761dbsm1005598f8f.0.2026.12.15.13.07.28
 for <qemu-devel@nongnu.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 15 Dec 2026 13:07:29 -0800 (PST)
From: Liviu Ionescu <ilg@livius.net>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.11\))
Subject: Cortex-M0+ and mps2-an383 emulation?
Message-Id: <6ADC699F-B045-47B8-993B-2A8D24CC5C88@livius.net>
Date: Tue, 15 Dec 2026 23:07:18 +0200
To: QEMU Developers <qemu-devel@nongnu.org>
X-Mailer: Apple Mail (2.3826.700.81.1.11)
Received-SPF: none client-ip=2a00:1450:4864:20::433;
 envelope-from=ilg@livius.net; helo=mail-wr1-x433.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

For my very extensive tests, I successfully use =
mps2-an385/an386/an500/an505, but I would also need a Cortex-M0+ board, =
like mps2-an383.

I did a quick preliminary study and apparently the effort to do this is =
reasonable.

If I manage to make it functional in my qemu fork, would you accept it =
upstream?


Regards,

Liviu


