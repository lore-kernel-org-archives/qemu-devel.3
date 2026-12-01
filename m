Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B61606A331
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzgVILG7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPiU-0001GE-8S; Tue, 01 Dec 2026 10:24:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYPiS-0001Fn-06
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:24:24 -0500
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYPiQ-00035w-8y
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:24:23 -0500
Received: by mail-dl1-x1234.google.com with SMTP id
 a92af1059eb24-1b5a2fca231so766579c88.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138660; x=1796743460; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z4b3C684tAVIHNEB788Ri5m+rnvgtF5s988j2p19qbE=;
 b=EzgVILG7vU3JkAeoO/3JZq0WkddWA6xiAhYmrCBq/LhJLGzA1ilBCm5K01GB4MJpWX
 eWRm0uYhkA2yjiB+atGs4qyvhAg3hoU46Lcad1Uf2SJ2ZkzTVTulnSl7YQqvhva3gYdP
 HZaV5HiFno1P0MPZk3ORbuB5Rm65TRmQY28MtGwFwwYafusmwebsmyC9OBjhThKuXSfU
 0KMWWFAPgxEbp6Ul9se4JmQCGOoC0NltRHcyelAx2O9V1zlqWUuFSIfQRkaFcJp8tKR3
 Hcx2HFt4vMk5VAUOjXSsLqKZYoZsCjAHnCJlQGcOessJGg5RfwDGmTap4Aor6uhFh6Jp
 tSLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138660; x=1796743460;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z4b3C684tAVIHNEB788Ri5m+rnvgtF5s988j2p19qbE=;
 b=i4nrfys3EiUGb3BOkhEQnwc2l2sHd3atRrH+/oqPFqAbH9BY7RpXK3JsVh8Z5DJEDO
 gLcLOpRa4XUgOkCo3EeP+73AasYthSsH06UNd2d5bohSFqCuxF2DM5wdeiQDyz6qQ3MF
 sa9OJPTclzasC9YhAcK7lC2n5EXi6NRGG96gdp2WtvxDsAd/9oszpj9Q2D1CuegjzUA1
 mzCGTnXxhCSUQccLBWstobAYE9aKI5Z13+q0Gh2zzyE68eYXEzvnQuyXOj8VBP5HCq2w
 h/9IoHu4QStEid5CratqQH8/49fWqeLA7gYluLlYv7WJIe0a3KyEi8t62A9NQHg0LVsp
 zPEg==
X-Gm-Message-State: APuU4Z+koYI5QFBbH6mlUc/9ib/irNz8EZkMdTmtFHChHEyjgabTN6wz
 JL5CMD/0MZt8619VJrJNF1CZnPjygmY4WoKMDQ29tfVBFkLW7Og9suB82T7iN5kvUdQ=
X-Gm-Gg: AZFdTZeYixZm2FX+Kzl7L/llLBNF1bHq8pCBg+UG/Jcc1YaHbMVMHFc8co6H0WiKB7V
 EpGQZmjfS8ApxrTfpzIrRTTvgF3ogvFMSyWAFt1g9Hj11htzHAClVq/KwCPe/ysaQdnagCwiYZ9
 mpV/paUqlwICaJRw7pI3ZsPayanAUJAVZpD09hQTkEyncbbSd88fN8uFXXF2yF9ohdgBOyT9KvG
 p4+DaB+xq82H96kFhhbEDbQ2yz9b/UqhpGnYOWxAZvyzFWj062aQ/iRXdfzX8Pydw8ZSHsOWRco
 xOFgxpstsPLN7Uo1+tSTm37M6f4MNed+PbOWeve5hx9lGraIS31spCxJo8h5iP6yn4LgPc1Cuw4
 Qu3kOQ9aMWmUB6TUYxFEYa1xoIxkFSfU0ntI+fEjGze1DRX934Kt7KqMha4pieL1zJDKG1XJD2h
 b1vdPgNIoGLj9ydu7YNjMAIr83iwm4Bgt8MTmj4TXS9oG1e02aoLAowHJwGVqaoM2m/0DqFkiks
 00pUp56jcxr+9sn2Ki9iFIaBrVWkSooIH4N5348e+ZRmyvC31bpktZtclwSieKUUaZlE314fmR2
 9ypLxdXc8HCTO4nj01jgFWz4L4dZKQFGYEppKUQXduc5sPqJ05HKCGjKoBKYin1yIb0p8xY/Sum
 LDg==
X-Received: by 2002:a05:701b:4506:20b0:14e:61bb:ec3d with SMTP id
 a92af1059eb24-1b556906918mr34390922c88.16.1796138659994; 
 Tue, 01 Dec 2026 07:24:19 -0800 (PST)
Received: from debian-zde-02.taild3f7fd.ts.net (45.62.118.35.16clouds.com.
 [45.62.118.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5568592adsm83501587c88.15.2026.12.01.07.24.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:24:18 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: qemu-devel@nongnu.org
Cc: kraxel@redhat.com, marcandre.lureau@redhat.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com
Subject: [PATCH 0/3] audio: clean up audio backends before QOM finalize
Date: Tue,  1 Dec 2026 10:23:45 -0500
Message-ID: <20261201152348.1108407-1-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1234;
 envelope-from=daoen.zeng@gmail.com; helo=mail-dl1-x1234.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During QEMU shutdown, audio_cleanup() unparents the audiodevs
container. However, remaining software and hardware voices hold
references to their audio backends, preventing backend finalization.

For the WAV backend, this leaves the RIFF header incomplete when
QEMU exits before any audio samples are played.

This series introduces an explicit audio backend cleanup method
before object unparenting, updates capture frontend pointers when
their captures are destroyed, and adds a qtest to verify the WAV
header after QEMU exits normally.

Daoen Zeng (3):
  audio: introduce audio_be_cleanup() before QOM finalize
  audio/wavcapture, ui/vnc: clear capture pointers on destroy
  tests/qtest: add test for audio backend cleanup on exit

 MAINTAINERS                      |   1 +
 audio/audio-be.c                 |  16 +++++
 audio/audio-mixeng-be.c          | 105 +++++++++++++++++++------------
 audio/audio.c                    |  19 +++++-
 audio/audio_template.h           |  21 +++++++
 audio/wavcapture.c               |   9 ++-
 include/qemu/audio.h             |   2 +
 tests/qtest/audio-cleanup-test.c |  50 +++++++++++++++
 tests/qtest/meson.build          |   1 +
 ui/vnc.c                         |   3 +
 10 files changed, 184 insertions(+), 43 deletions(-)
 create mode 100644 tests/qtest/audio-cleanup-test.c

-- 
2.47.3


