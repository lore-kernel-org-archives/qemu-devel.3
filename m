Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC05606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dryad.technology header.i=@dryad.technology header.a=rsa-sha256 header.s=fm1 header.b=t5YpyLYW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OUZprSze
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbThU-0005Y4-Tz; Wed, 09 Dec 2026 21:16:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mcc@dryad.technology>)
 id 1xbThH-0005Wy-H5
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 21:15:54 -0500
Received: from flow-a8-smtp.messagingengine.com ([103.168.172.143])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mcc@dryad.technology>)
 id 1xbThF-0003MC-Hg
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 21:15:51 -0500
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
 by mailflow.phl.internal (Postfix) with ESMTP id DBA611381AC7
 for <qemu-devel@nongnu.org>; Wed,  9 Dec 2026 21:15:43 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
 by ams-compute-02.internal (MEProxy); Wed, 09 Dec 2026 21:15:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 dryad.technology; h=cc:content-type:content-type:date:date:from
 :from:in-reply-to:message-id:mime-version:reply-to:subject
 :subject:to:to; s=fm1; t=1796868943; x=1796872543; bh=Y/046j5kOc
 HIBFE5leD+vZyP9LGr3nG8VIxWM5MQqd8=; b=t5YpyLYWQkc2Op4oqwIIE8wccJ
 qokkGewTJ2w6GhNOVHZ+Tty0aRG6bSMQvwy19GCL9rQ6cPwg0bokf/W1LD1nc/wH
 f3jq8Vv8kuabsOI7T5GdDj1MMKNd0OHpUcSSUmdGDJYR01A4gh8P35rte4i2O8UD
 WFDZIB/DvVHyj77mzx+eK5zABeq9x/0N/fIT2iR3W6Di4C4AelNnm9iANA530yFf
 UfD2oRJ4Lyx7u9T0WVatM2S38mx99q7fOoOCE0hTIedu/hgvd822v1KR3Rx5EAfM
 zmq1fUAQkZCejL3oF+DzOh8KojMnDSSTb+O7HwiRuSmMR1XgI2cOhDKKnGgw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:content-type:date:date
 :feedback-id:feedback-id:from:from:in-reply-to:message-id
 :mime-version:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796868943; x=
 1796872543; bh=Y/046j5kOcHIBFE5leD+vZyP9LGr3nG8VIxWM5MQqd8=; b=O
 UZprSzeD2eEFnz8FOIJby6o+kjaQ54stkWZWZnaBA05Z2kBoo8kSJRCa3HpuPNLP
 zpt73YD90hKn21yi7zJSJytREwSQehnxIAY7iYN7YWjqUGiAsQz3DBe9iR8um+51
 dk49vdKDup3y79vKUPO2sK+757k16no1rwUsbzRC71niacxGG/nWkTzEoQNA0VTs
 lLlcpQysUgno6pM6Gy1PsK6FX2NM/1HWrQjWK6EPS9Ys3C65k/Ajb7cbf3uyip0o
 FD27Xs0+/IjRuDlAXJx7Svw/DAzx6NznitPDwPPjq+eoRdtiSqsRQBLqPOJ4oXn7
 mXGU9d4I/Pu71SizI15iQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=dryad.technology a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796868943; d=dryad.technology;
 mf=PG1jY0BkcnlhZC50ZWNobm9sb2d5Pg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:bRDf4YqFhLBLaxVgmahQptI2I72nO8EH2ipMtNIfvjv5PxI
 2hhm74GUV4sPmZJXu7JSz8MxR9aSqrGrLTkfZC4cWH7WIJHZL9P0qpImwOFTDMWv
 lEfraTtjD4o5cVQOh7RwhQLsbs1JUw9kHffxaNwhjBofcK2QW7Q0GnCUKH3sNEVq
 Y4XKXggxSLtnm+0MEsclltj3kQBrov9/e9HgkJ4Lgt8ug1K628qMn8n9cAwSfvxP
 Ez1fqFbFR4+xBYqBbZzqZK7bQsHZkkUM9trJAMPw7Fj5IV2RKnyDosJPeDZ1l+Zg
 fjgUXAyQmW6GW3KHmyJY0DAZ279cRdzkBrjHGfA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=8;
 hn=content-type,date,feedback-id,from,message-id,mime-version,
 subject,to;
Message-Instance: m=1;
 h=sha256:Ua/WyIBMzEoPIeQ4gH4djqWWBHISiKJedYOYGW5h1Dw=:Y/046j5kOcHIBFE5leD+vZyP9LGr3nG8VIxWM5MQqd8=;
X-ME-Sender: <xms:TQsaa5a6lhHroCgGXfJPzcEJ5CcLKI83Ng8kd1byyLBafhtZWUu9og>
 <xme:TQsaa7MJp9prqFu-jAMFL_SbvGjfSDIg8UwGHua688yGPBEBSZ7imfpKD67Q-eIQV
 _59oA1gl6_rvWbbg2O_ngPTdb4mvJ2nNsja0M0CbRLrN7ZiSkhYRFYo>
X-ME-Proxy-Cause: dmFkZTElp3Yn5/1czNAEvAgGZZUfAoEBF/aAi+TZ5MAUwiI+CCbBJmMI14v+TQMPRYPZLp
 sO6UeYcHhONsHb6m9Ib3JGQ55LybISs4mcOe/i3UNOSXxNSeqy9VI69p3j+SDEf7t7GAU6
 0c0zLLi8QOiXc6DiuVz+GS7/VfEAOUtwqOwR0Ze21IRx19YOAP75jw7IuukBnJCrUgO2y5
 hWhOLbbcXLNbbmr6xZ1ydxXGD8XxL4QTzIyZMIENGEAtoJi+y00IAYigrQ21dOVXc4HxzH
 FbLABV8bR+w/CwY60LvOzSdyE2Q+Yg3bJ0/fLAsR9S1uEd+hglTagYWIYDhGTX60xvQ0Qq
 D9KHzA6CVAjsRMXXRRWCiIqb8smfJnCd5wcaUE8826UmIiq5BLz5T4Jb+gdRGQ8k61Obaj
 qjoSymb6XGklLIoov0GLqkDovwHSfWai9bp1uQFZVnDR7QAJ3rJD6urVgtig5risEgJI1M
 VG7oM+j/VSeA9Fnx/KbAcLOygxXwBy4Oj1tE9VSKhfvKYwhvAW+5I3OYpH4o1mZiC07IDd
 ZtGBA2C4lPra4wzJnpIShFZ+swKlaX8VcEN6mt+ayIkLmizv9MENnUcWfDFGTpLFrbr6NP
 7ECqc8Xni+8V6guP2oyDPGRyQHBKH/2l4nKkd0GrlCjs0dqJRR795qdYV7+A
X-ME-Proxy: <xmx:Tgsaa28CXfBqeb5AUMI4jIRbP3VXD9j0cPZV1L-ifOq6223KftTSkQ>
 <xmx:Tgsaa9rXvQ4I3CT20TBUTBM2hEspaY7jrh824nnCRByWMMn3CcOk8w>
 <xmx:Tgsaaxov3Vv0k1kgZqgAn51Z2LRV4uad--jalC5S3bOlfySBbL5G8A>
 <xmx:Tgsaaznr6zVfPcedN5h_4Ld4K95bJRhlJORBB-yrDoyUkGfUlaRGVA>
 <xmx:Tgsaax0Kz3gyr4dPjdWAhtL9QXpbtyCIfJ8F_RWEN21FqrFMT3rIbeR0>
Feedback-ID: ic0c04a96:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
 id 99010F8009C; Wed,  9 Dec 2026 21:15:41 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:15:21 -0500
From: "Andi McClure" <mcc@dryad.technology>
To: qemu-devel@nongnu.org
Message-Id: <873fe5dd-8b68-4d23-a036-91cf76bcc395@app.fastmail.com>
Subject: Correct steps for modifying qemu command-line arguments?
Content-Type: multipart/alternative;
 boundary=fb69ec0fff9d8b328ce9176e5ae4d5f08594e376
Received-SPF: pass client-ip=103.168.172.143;
 envelope-from=mcc@dryad.technology; helo=flow-a8-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--fb69ec0fff9d8b328ce9176e5ae4d5f08594e376
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

I am interested in writing a patch that would involve making a modificat=
ion to the qemu launch arguments (specifically the "sub-arguments" like =
-display gtk,subarguments=3Dgohere . I am trying to tackle Gitlab work i=
tem qemu#4824).

It appears that a single argument change requires alterations in various=
 places, and I am not sure I have found them all. The fragments I've fou=
nd so far are:

- `qemu/qemu-options.hx` - sphinx documentation and --help generated fro=
m this
- relevant file in `qapi/` (see `docs/devel/qapi-code-gen.md` for format=
) - generates the options structs and command line parser (plus controls=
 for the qapi control socket)
- file which interprets the args structure you created/modified in qapi

Are there other files that should be modified?

If I can get answers on this I may try to submit a docs/devel/arguments.=
md because the "qapi" part was not obvious (qapi-code-gen.rst doesn't hi=
nt the system is related to arguments)

Also, one other question=E2=80=94 does this mailing list require you to =
be subscribed to send email to the list? I subscribed so I could send th=
is but the volume is extremely heavy. It would be more convenient to jus=
t read any replies on the web interface.
--fb69ec0fff9d8b328ce9176e5ae4d5f08594e376
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><title></title></head><body><div>I am interes=
ted in writing a patch that would involve making a modification to the q=
emu launch arguments (specifically the "sub-arguments" like -display gtk=
,subarguments=3Dgohere . I am trying to tackle Gitlab work item qemu#482=
4).</div><div><br></div><div>It appears that a single argument change re=
quires alterations in various places, and I am not sure I have found the=
m all. The fragments I've found so far are:</div><div><br></div><div>- `=
qemu/qemu-options.hx` - sphinx documentation and --help generated from t=
his</div><div>- relevant file in `qapi/` (see `docs/devel/qapi-code-gen.=
md` for format) - generates the options structs and command line parser =
(plus controls for the qapi control socket)</div><div>- file which inter=
prets the args structure you created/modified in qapi</div><div><br></di=
v><div>Are there other files that should be modified?</div><div><br></di=
v><div>If I can get answers on this I may try to submit a docs/devel/arg=
uments.md because the "qapi" part was not obvious (qapi-code-gen.rst doe=
sn't hint the system is related to arguments)</div><div><br></div><div>A=
lso, one other question=E2=80=94 does this mailing list require you to b=
e subscribed to send email to the list? I subscribed so I could send thi=
s but the volume is extremely heavy. It would be more convenient to just=
 read any replies on the web interface.</div></body></html>
--fb69ec0fff9d8b328ce9176e5ae4d5f08594e376--

