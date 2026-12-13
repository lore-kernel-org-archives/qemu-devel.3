Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC927606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rlnm.net header.i=@rlnm.net header.a=rsa-sha256 header.s=fm1 header.b=WEuh03CY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=D9DjRRoT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcktw-0006eW-7u; Sun, 13 Dec 2026 09:50:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@rlnm.net>) id 1xchfK-00027Q-J2
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 06:22:54 -0500
Received: from fhigh-b7-smtp.messagingengine.com ([202.12.124.158])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@rlnm.net>) id 1xchfI-0008HZ-40
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 06:22:54 -0500
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
 by mailfhigh.stl.internal (Postfix) with ESMTP id CD9757A01F0
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 06:22:48 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-09.internal (MEProxy); Sun, 13 Dec 2026 06:22:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rlnm.net; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:message-id:mime-version:reply-to
 :subject:subject:to:to; s=fm1; t=1797160968; x=1797247368; bh=HI
 h9DTAZQPeic+Vjo4XlXOQAMzs2ZTp5Z/OXV0+uMyg=; b=WEuh03CYiF+4fnm5oq
 71+S0nMJ4aH4XD7OOBq5f1UK8t3In2JqVtwHe1G371Xh61WfZu/wSxIW2FddggNk
 lriI4SezKX2u6J5s1PpHmigiSzY1KAQ0FQ7rsaergBJsANcWTAKJNujJgbuTxsQ9
 FrhWx47UP7qwhkZRGFcdIuAV0QThI+0TWU38/VUY2VHrtAt6u7qlU5gpPNcYOSb4
 HhQpgaT1YgEsjDOl53wnzgEjVp0/yZ89YSMsiCdEJvMOtFMbh/Z5oHetERyiTPlu
 uXOeiX6q58nF++X9adVf1giC8zD/vVIsvcigzS7u7YqnFIy6e0+s0PcH6OvSpvOf
 CHIQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:message-id:mime-version:reply-to:subject
 :subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1797160968; x=1797247368; bh=HIh9DTAZQPeic+Vjo4XlXOQAMzs2
 ZTp5Z/OXV0+uMyg=; b=D9DjRRoTV6Hg4AVVoqY1UPqEVXd+6pNP1c7Lyl9+wbN7
 PK43Y1VygnKmP9lI5vdJ2Mnpr6s9JnW15yJKNsiPVLit/0R8OJVMvBDjsfTLz1cr
 tj/2bgAopV3L1Dr3VV8V3MdbCp6DAMz2oqLnVh+vpDpYJgei43EOZ6Rrnc8R63Ah
 fqIB+0zKwPX0R3puQd3CZrQ7pKTRIhJbSwRRShqYhnH9b4Dc2d2ZVAJDQipqs9VQ
 PrgYYH7H70FZECv4kuJmXm4F0spZJLi5KHgbHAZIr8wuYvX7Pl/R8my8WccA+A66
 sci55Snqe4BUbOEZTwNM7ZHGzl2GzLbtMY03pnu3BA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=rlnm.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797160968; d=rlnm.net;
 mf=PGdpdEBybG5tLm5ldD4=; rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:a4saKhaRzQTxrhDMS7I2yDJadQ7t478G7SoslQclVjCQlZY
 WJNmOFsc09feLu4aqtFUtdeFOINS3I0LWDTNe6nLvkvzJYfZKGeFX5uxVY1zpdaF
 HtAok1pzyVzIA2WEOe3VvMTKzDefZlv1seCv8DfvC6NeNSELItsVYACpjuIv6vtW
 2GgjVfaoGpcwTGgv/2bZcnM79pv8028mDojLyBp9jhWPcWr9MmMqrWwY75SXCHeA
 m0MA7xArIOlJzcMsTjNVBSn+7G8zlc99ClPmgI60PmFUS/DVsIYFmNsMRQwcUxu1
 FYjm0annXyiKoz9u339rELJlkNorrB6Il8Wt5ng==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=10;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:26Gqlsv/QeWRsUxL4G6ZJPaN+PVFk6zzTa7GDGWPdC8=:uvlXXq1vacG1ViAeCuPnzRoYxLkjW7zNfs6K60rLS40=;
X-ME-Sender: <xms:B4Aea-3CsUgpIP9XeMyQCqvhBnHXCqJphIRG-8EdrThLQbTILu86iQ>
 <xme:B4Aea3_TefyKYj0SFodhb-PrK6v236ofZLniZdeMpihtCL-zZfopCn2uXW93VBL1A
 ynX4WrKjoQIreCMWJr0_uitsV5fQbeZvQv2K_5kvwl2a0TirOBNZhY>
X-ME-Received: <xmr:B4Aea_O5CbK_3LsJpaaCpE72TapkNndF5wtLlTo3XtIBtnqoBR6v6RxVhwxKHSy9nQ6vfcQCfr1HloKFp43N8ZdbSoVzQsTTc5tX3SErxiM>
X-ME-Proxy-Cause: dmFkZTExGy6HYC/87S23xlY78oUzdV+5DT9bh0PrmWMQH8PvIQIGWLsIgeXESjFmCAZOz7
 eOSp8aHN3zDIs+WDcnQM3HBZWznh9lGxt232iFG5tnamPXKQf/kfrTHSdVmfq4ADmtptPI
 svBeECZVAeoJtq5wZz2DcVth0reXI/NCxmuU0XbkCCpGiA4F8X1MfQuyDkOjfpo/28sC6t
 tfTkfzY5RoMeMvr+CrLLMz4PsGZrKNQWqYiE7h2woM3T5/58Pm/hmw9SdfeT1XopmiQMbx
 PxKzIrckqKB907Mm5tYyZcD/7w8+qs/kie9f/JWUw1mWd0zTN2Cufp/4Q3CC5wkEy8EdIC
 eICdqDs0W4MUiqPN7zufNUzsd0+2NRhGDaWwq2auOfBWuj4owafLzcX1oNmCsP7O4ziXar
 vw6X09c7xGgNMlNbQovXe4QKOYxccLHevxJENbaWIsLKK8qUqt9Ku33Qm8+dKoGGRUUjpE
 LgcBb/h7UH23hwHUd3vikOxltXhYbOkC2jw2P+++R1xKwZOOdMWs2Uferd1dUpaL/KsTQn
 Geb59t7YB6+bxcw79bpxjHQGwox1tMzJ/JyCeXFSOt9WxQaFheFmWA0bEAKV1ZFlGcQQ/e
 wy/DG4B5IzGY6t/k19iON/KwU4szcgD+CIe3CjWtqlkxLwESyf3lXC8MQeSQ
X-ME-Proxy: <xmx:B4Aea7eo2TYXCvr5SMfgZ4CAyoffbf99GyFus3kc-o_qRsAoe4FFxw>
 <xmx:CIAea-X8CliOtOZDVlIMFOZc086Gyiw3Qx-I0E9ucMk5pcSp19ruCA>
 <xmx:CIAeazjF-xhGFJYl9v48lsEmUr1eOeyWoamwWAo46h_7C4FxvYWEMA>
 <xmx:CIAea9-QPIyLiiXYdNDk9ZU6so5I6B5R-OgKDNrlcP_14grVWj3zyA>
 <xmx:CIAea0XiH1xEW9fSW2QCj9xXV6BSuToHwYbaP275NnutEQAAWcAb-_FK>
Feedback-ID: ia99e48bb:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 06:22:46 -0500 (EST)
From: Florian Albertz <git@rlnm.net>
Date: Sun, 13 Dec 2026 12:22:25 +0100
Subject: [PATCH] gdbstub: avoid reporting stale register values
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-fix-gdbstub-register-request-v1-1-65351dd71e95@rlnm.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQoCMQyE4VdZcjZgK1H0VcSD7Y41HlZtWhGWf
 Xej3uaD4Z/JUBVGh2Gmipea3idHWA2Ur+epgHV0U1zHbYhhwxd9cxmTtZ64oqg1VB/PDmssQWQ
 vGTskIU88Kvz/yx9Pf1tPN+T2bdKyfADnXJO0gAAAAA==
X-Change-ID: 20261213-fix-gdbstub-register-request-515595ce7eb5
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-trivial@nongnu.org, Florian Albertz <git@rlnm.net>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=202.12.124.158; envelope-from=git@rlnm.net;
 helo=fhigh-b7-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 13 Dec 2026 09:49:51 -0500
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



---
When connecting to qemu using the gdb stub, the lldb debugger uses `p`
messages to retrieve single register values. This is in contrast to 
gdb, which always uses `g` messages to retrieve all registers at once.

Due to a missing `cpu_synchronize_state` call, qemus handler for `p`
messages currently reports stale values, resulting in broken lldb
behavior.

Some additional information (including packet logs of comparable gdb
and llvm sessions) can be found in the linked gitlab work item.

I failed to add a test because as far as I can tell, gdb only sends
`p` messages as a fallback and I found no easy way to provoke it to
send one inside a test.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5157
Signed-off-by: Florian Albertz <git@rlnm.net>
---
 gdbstub/gdbstub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/gdbstub/gdbstub.c b/gdbstub/gdbstub.c
index 38fe56a5d3..b5b4984948 100644
--- a/gdbstub/gdbstub.c
+++ b/gdbstub/gdbstub.c
@@ -1247,6 +1247,7 @@ static void handle_get_reg(GArray *params, void *user_ctx)
         return;
     }
 
+    cpu_synchronize_state(gdbserver_state.g_cpu);
     reg_size = gdb_read_register(gdbserver_state.g_cpu,
                                  gdbserver_state.mem_buf,
                                  gdb_get_cmd_param(params, 0)->val_ull);
@@ -2521,4 +2522,3 @@ void gdb_create_default_process(GDBState *s)
     process->attached = false;
     process->target_xml = NULL;
 }
-

---
base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
change-id: 20261213-fix-gdbstub-register-request-515595ce7eb5

Best regards,
--  
Florian Albertz <git@rlnm.net>


