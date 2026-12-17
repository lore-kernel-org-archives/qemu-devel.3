Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B38606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWyG9MAE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe3t7-0007W3-SW; Thu, 17 Dec 2026 00:18:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arisetty@gmail.com>)
 id 1xe1Lk-0004KZ-N8
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:36:08 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arisetty@gmail.com>)
 id 1xe1Lj-0004wx-5V
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:36:08 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-387609bc451so591731eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797474965; x=1798079765; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=v2j1ne5QaQhqXIHLg4esJ8bIjousoEVD/6WeLtnaMLU=;
 b=rWyG9MAE9WWswG2u9vTyRDNVBtFcGQia2v51F1I/I4iouULVCK6vTHZbnreBgWVyHn
 LZ3EJrRlmBYn8vmJ9gjNjnOXNLbO0M3GAILN6ckvRlzlvx6mYUq1LniS08yDN7DFOcD1
 whccJsfj8703t/byNXmevG0Q6zAJIPtpPfOm+E+9GGNVb9zwGssEiNqFMgCfmAknvlLq
 +PMPs4MGqgMGq8AMmpQZI20ICkRHjPQeltpunz1cgdUJ8LykPk+InporrcVFGqrO7u56
 WFPtyvyb2UR2SvRkoK2Fbvab/fMYNYhS4TlWji5sksKpR7bs7FMm942/aQ1ecPzeQYeC
 Uc1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797474965; x=1798079765;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v2j1ne5QaQhqXIHLg4esJ8bIjousoEVD/6WeLtnaMLU=;
 b=CpugvSqF96XpvsmIx8e0AxQznNm/J7+p3Wtpm68ExRs/tA6Eox4N3gKSxea3myBt/9
 MTSbJASqoMeJu/NBlhk1LCDKBzGRzFj0HIrmcZx8e/vMbQ3cDrA7zAuvCpDn0pA1QIk3
 FsBvTNAzV7ZrC5t9CSZt3JtSFQJP2BplfpaTrm8Ek9IzzND8IChFuhf1U+fyrDPSn5ml
 8mavULObqo/4013MiWIlSq6hpLNNHAR13TDBqGr+ydnh13XqlpnGWXnvxMHQdfobtWge
 t0pnGbS2jrEKw8HUrQCwrygJb3vswXb6XkQmuiRIVIyLATTayPz2IGFBixHkhnnQkuZO
 ZL1A==
X-Gm-Message-State: AB4q+uEPjJjn7dcCPj15dyOtXu4SyApt5cEYOw1VzDPInk2hphudXAgx
 9Z/JyFpW74e2Az3FmAqu0ZS3IVGNMozzK8gxgdQ70Fa6KQDP5IGscHZkQA7xJQ==
X-Gm-Gg: AZFdTZeYUM2zH2o2gYWlO7fyrEN7ajGPxoAf0WbTIfURt++vamOz9p7nvZArEU0eWaf
 f4bWdwsexYXDMCIY2k1+0sRNVaVqAtgkHlX2raVE39m+DfSVDX9sxcmkBYElJVAtg2BGY5ECEf7
 eIUqAYGH4euwacT10GgvlOSP+g9hNdZUn5B+4PAcv68DLSwehTexcdCrc+rQivpe90BlzIx0+38
 +kNUwhnISn9aBSAyNlyK25Yb+OacIOzHhV/X/PnidKBekbcVwDytQjV5lTCs8O1ZHOkM1wXcOYW
 TXe3nWyVAH3IjRj4pogsJOK1+1JOM4q/RK3Dvqy/Jfnp2Wqzlmli7mp3/YWXfJD9BdLBJOGIQBv
 2v30ZLbasw+9Slck5SJddFRyJ0fzWd743sJDd21+mudKVaYcKR9HUwaoAyg7//cchKwKj3ruqKi
 5tLYdJswFlfXYNYVcoO0HMppR2gMyq5ZNIMj84ESyTkPKc/V/hhiYWV3u8fV7wS+ISQlLbS8TB9
 ZxXjQXpTUZgkWBetuNBQaD10PDiepmITylcZzJYiiZJc+Qkf46Fgij2JD/OF5Kic1FSNBObrJK2
 A36bUzmckY516egSnRDiBvirGvaVoF0n2zOSuSddh6lovqVC2pm4OVaj6qlYQgBtbWqNmcJ9Xe+
 OMqbpwHRjHpmd8fU=
X-Received: by 2002:a05:7301:4185:b0:383:9f52:e54d with SMTP id
 5a478bee46e88-38a725f283cmr384680eec.8.1797474964896; 
 Wed, 16 Dec 2026 18:36:04 -0800 (PST)
Received: from sjc-mpif4.attlocal.net
 ([2600:1700:38c1:3ae0:7886:a5cb:2b9a:bbe2])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a30a7csm15613343eec.17.2026.12.16.18.36.04
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 18:36:04 -0800 (PST)
From: Chakravarthy Arisetty <arisetty@gmail.com>
X-Google-Original-From: Chakravarthy Arisetty <carisett@akamai.com>
To: qemu-devel@nongnu.org
Cc: stefanb@linux.vnet.ibm.com, armbru@redhat.com, eblake@redhat.com,
 Chakravarthy Arisetty <carisett@akamai.com>
Subject: [PATCH 0/2] backends/tpm: add vTPM health check ping and QMP interface
Date: Wed, 16 Dec 2026 18:35:59 -0800
Message-ID: <20261217023601.32726-1-carisett@akamai.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=arisetty@gmail.com; helo=mail-dy1-x132a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 00:18:39 -0500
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series adds a lightweight health-check mechanism for QEMU's
tpm-emulator backend to detect hung or unresponsive swtpm processes.

Motivation
----------
When an external swtpm daemon stops responding (e.g., due to a stall or
deadlock), QEMU currently has no proactive way to detect the outage
over the control channel and surface it to management layers.

Summary of changes
------------------
Patch 1 adds CMD_PING (0x14) / PTM_PING definitions to tpm_ioctl.h,
a generic tpm_backend_ping() hook, a periodic health-check timer in
tpm-emulator (5s interval, 1s timeout), and stale-response draining
(tpm_emulator_drain_stale_ping()) so delayed responses from a timed-out
ping do not desynchronize subsequent control commands (such as
CMD_SET_LOCALITY or CMD_CANCEL_TPM_CMD) when swtpm resumes.

Patch 2 adds TPMHealthInfo, the on-demand query-tpm-health QMP command
(returning health status and round-trip latency per backend), and the
edge-triggered TPM_HEALTH_CHANGED QMP event on state transitions.

Companion swtpm change
----------------------
This series depends on adding CMD_PING (0x14) support to swtpm over
the control channel. I will coordinate the corresponding swtpm patch
in parallel.

Testing
-------
Verified against a live swtpm-backed guest (with -smp 2 and tpm-crb)
by pausing and resuming swtpm with SIGSTOP / SIGCONT:
- Sending SIGSTOP triggers a PTM_PING timeout and emits
  TPM_HEALTH_CHANGED with "healthy": false.
- Sending SIGCONT recovers the channel, drains any delayed ping
  response bytes without control-channel desynchronization, and emits
  TPM_HEALTH_CHANGED with "healthy": true.
- Subsequent query-tpm-health calls and guest TPM commands succeed
  without guest vCPU lockups.

AI-used-for: code, docs

Chakravarthy Arisetty (2):
  backends/tpm: add PTM_PING health check over swtpm control channel
  qapi/tpm: add query-tpm-health command and TPM_HEALTH_CHANGED event

 backends/tpm/tpm_backend.c   |  12 +++
 backends/tpm/tpm_emulator.c  | 193 +++++++++++++++++++++++++++++++++++
 backends/tpm/tpm_ioctl.h     |   2 +
 include/system/tpm_backend.h |   4 +
 qapi/tpm.json                |  55 ++++++++++
 system/tpm.c                 |  37 +++++++
 6 files changed, 303 insertions(+)

-- 
2.50.1 (Apple Git-155)




