Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAC9606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sjtu.edu.cn header.i=@sjtu.edu.cn header.a=rsa-sha256 header.s=default header.b=U6wNCJWG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeSWc-0004eE-0p; Fri, 18 Dec 2026 02:37:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <functioner@sjtu.edu.cn>)
 id 1xeSWa-0004e0-6s; Fri, 18 Dec 2026 02:37:08 -0500
Received: from smtp186.sjtu.edu.cn ([202.120.2.186])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <functioner@sjtu.edu.cn>)
 id 1xeSWU-00022z-Ky; Fri, 18 Dec 2026 02:37:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=sjtu.edu.cn;
 s=default; t=1797579403;
 bh=Yzl5SBPb4CW67MG53bvu08PkxsfP3q+66gNO7imGiCI=;
 h=From:To:Cc:Subject:Date;
 b=U6wNCJWGXFuO72xc0MYhXDsZ95cwLVBNjdlOfFNhyv260lbRZ/kOlR2737J2YEW1r
 rC8QHIujyMJ1EtZuqn0a2vasv4biUK1Xe4sXD4DXaC4gQxKurKj9Wzwb8/8D0UWlJF
 cypNYigfWokFl7/tyLwXMPhubQ7hNR02iZV97GZGiIag3l3gKcUnHLdDdoUn2eQcJ+
 d7f6uHAqnes4iTj5VRBXiE57okCbUBZ7FKWvZRUL/t4zLlnrbR+CGmiUdy0Xlm85+C
 Tn0v6WiEfQooDQ0dr87r/qWOWdi28580HshNsEw5ETMt8W0QZbwI8a9bAT8vN/KiBJ
 Z1N8wyVYlbTSQ==
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp186.sjtu.edu.cn (Postfix) with ESMTPS id E042C2FF3BA;
 Fri, 18 Dec 2026 07:36:43 +0000 (UTC)
Received: from pc.. (unknown [202.120.40.100])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id 29D74143577;
 Fri, 18 Dec 2026 15:36:42 +0800 (CST)
From: Ziyang Zhang <functioner@sjtu.edu.cn>
To: qemu-devel@nongnu.org
Cc: pierrick.bouvier@oss.qualcomm.com, alex.bennee@linaro.org,
 erdnaxe@crans.org, ma.mandourr@gmail.com, riku.voipio@iki.fi,
 laurent@vivier.eu, richard.henderson@linaro.org, florian.hofhammer@epfl.ch,
 qemu-stable@nongnu.org, qizhwei@sjtu.edu.cn, yunwang94@sjtu.edu.cn,
 xiamy@ultrarisc.com, xukl2019@sjtu.edu.cn,
 Ziyang Zhang <functioner@sjtu.edu.cn>
Subject: [PATCH 0/1] docs/about/emulation: pin the Lorelei release used by the
 dlcall example
Date: Fri, 18 Dec 2026 15:36:39 +0800
Message-Id: <20261218073640.487649-1-functioner@sjtu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=202.120.2.186;
 envelope-from=functioner@sjtu.edu.cn; helo=smtp186.sjtu.edu.cn
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The dlcall example in docs/about/emulation.rst finds the Lorelei devkit
version by following the GitHub releases/latest redirect. That text has
shipped unchanged in v11.1.0 through v11.1.4 and in v11.2.0, so every one
of those releases depends on whatever Lorelei publishes as its latest
release next, which may change the tool interface or the archive layout.

This patch fetches release 1.0.8.0 by name, the release the example was
written against. Only the VERSION line changes, the rest of the example is
left as it is. On the Lorelei side, releases/latest stays on 1.0.8.0, so
the documentation already shipped in 11.1 and 11.2 keeps working as well.

Tested by running the example from the patched document verbatim with
QEMU 11.2.0 and Lorelei 1.0.8.0 on an x86_64 host (ARCH=x86_64), which
prints "(from the guest)" and then "(from the host)".

Cc'ing qemu-stable since the same text is in 11.1 and 11.2.

Ziyang Zhang (1):
  docs/about/emulation: pin the Lorelei release used by the dlcall
    example

 docs/about/emulation.rst | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

-- 
2.43.0


