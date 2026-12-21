Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615BB606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 02:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=M1TA60lo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=1KcFec9H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:References:In-Reply-To:Date:MIME-Version:Subject:
	To; bh=aK+V/kdYK/sk7V4SaJYxbniacS/c/FUcTSgJctqpfqY=; b=M1TA60loYRVEv5A9Kk4v+6
	HarqNE1vL8FoSSV0p3f+vJHAjSfNnQlkte24CAl8gxIfb9AXkATC77qC+Fa9YnEEbCVj8uSCkdZtW
	TRwWYl5tbeFt9Kn511TwofBbfc5ayJlzMYGGtXm9kHYitzA2jHAAQDtsOgzeYMbMDYltwzE+nDP9B
	qJ/wtzmXPjWxvEMIs9+Rpz5WvwidnzA5ouC0JCQP7WhVvjERiNoe8eMd+dOpgea1r4Sf8kJ3rmQ1Z
	8paUQZhzDWXRps+55MMedHZEbbL3Zs7S1I3KIEL9ElK4Mii5KYqcsBlURDUPNt84GuPiiKsm6aGFw
	xb0yb/Pe1+AQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfSpg-0006Ar-BG; Sun, 20 Dec 2026 21:09:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <domestos48@mail.ru>)
 id 1xfSpe-0006A1-9Z; Sun, 20 Dec 2026 21:08:58 -0500
Received: from send202.i.mail.ru ([95.163.59.41])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <domestos48@mail.ru>)
 id 1xfSpZ-00089s-0P; Sun, 20 Dec 2026 21:08:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; h=References:In-Reply-To:Content-Type:Message-Id:Date:MIME-Version:
 Subject:Reply-To:Cc:To:From:From:Sender:Subject:To:Cc:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
 X-Cloud-Ids; bh=aK+V/kdYK/sk7V4SaJYxbniacS/c/FUcTSgJctqpfqY=; t=1797818930;
 x=1797908930; b=1KcFec9Hv+H3DEGWm7pUJ9PISSQb5B4/cKlt8SdaCyQGUJI+0Nazku+QY8RCU
 NCfFSAZS1BYXR0+YGbTU+T9z7QothatJ0XqK09chPk4BdWa6YtXQjKvBosYoXGQrAGSdkzpwDQxCT
 vymU4x3JIh+//2QCuhRs35Q/FLi+UNfB1/cXE6mt3slWyfsCKXHftUWAade+w25LHQu7MnELXq2Hh
 KK5OLnYOLtlRUSU+PpnIDJlsMH2C823763KZtGBQvtkBHjfOEHujgBBP6W7Iu2E+0WdfLluK14o77
 bVrsHHzd/agV/wVTCNHmmaG7DpN07TFnNu3NXhcHHmS2AluS8A==;
Received: by exim-f-6dcc7474dc-2xjxj with local (envelope-from
 <domestos48@mail.ru>)
 id 1xfSpS-00000000Dm7-1S6R; Mon, 21 Dec 2026 05:08:48 +0300
Received: by e.mail.ru with HTTP;
	Mon, 21 Dec 2026 05:08:46 +0300
To: =?UTF-8?B?RGFuaWVsIEhlbnJpcXVlIEJhcmJvemE=?=
 <daniel.barboza@oss.qualcomm.com>
Cc: =?UTF-8?B?UGFsbWVyIERhYmJlbHQ=?= <palmer@dabbelt.com>,
 =?UTF-8?B?QWxpc3RhaXIgRnJhbmNpcw==?= <alistair.francis@wdc.com>,
 =?UTF-8?B?V2Vpd2VpIExp?= <liwei1518@gmail.com>,
 =?UTF-8?B?TGl1IFpoaXdlaQ==?= <zhiwei_liu@linux.alibaba.com>,
 =?UTF-8?B?Q2hhbyBMaXU=?= <chao.liu@processmission.com>,
 =?UTF-8?B?RmFiaWFubyBSb3Nhcw==?= <farosas@suse.de>,
 =?UTF-8?B?TGF1cmVudCBWaXZpZXI=?= <lvivier@redhat.com>,
 =?UTF-8?B?UGFvbG8gQm9uemluaQ==?= <pbonzini@redhat.com>,
 =?UTF-8?B?UklTQy1WIFRDRyBDUFVz?= <qemu-riscv@nongnu.org>,
 qemu-devel@nongnu.org
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gaHcvcmlzY3Y6IGZpeCBJT1RJTlZBTC5HVk1BIGZvciBu?=
 =?UTF-8?B?ZXN0ZWQgdHJhbnNsYXRpb24=?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Priority: 3 (Normal)
X-Mailer: Mail.Ru Mailer 1.0
X-Senderfield-Remsg: 17969949401194916983
X-Senderfield-Remind: 0
Date: Mon, 21 Dec 2026 05:08:46 +0300
Message-Id: <1797818926.16093391@5.f.mail-release.rc.mrucl.ru>
Content-Type: multipart/alternative;
 boundary="--ALT--87b98B12Be69cCDdB3C5eBdB261b231B1797818926"
In-Reply-To: <de04a531-188b-4b70-b12f-f095c483cfed@oss.qualcomm.com>
References: <20261129081534.437370-1-domestos48@mail.ru>
 <de04a531-188b-4b70-b12f-f095c483cfed@oss.qualcomm.com>
Authentication-Results: exim-f-6dcc7474dc-2xjxj;
 auth=pass smtp.auth=domestos48@mail.ru
 smtp.mailfrom=domestos48@mail.ru
X-Mailru-Src: fe
X-7564579A: 646B95376F6C166E
X-77F55803: 119C1F4DF6A9251C7754AC7D1C0A229DBD5DD7A0414CD5D5E26E5A442299D5E68FD872164937FA4C7D0A2222EA8356763DE06ABAFEAF670560AB9857BBE5F3A98AAE0A5BE3E8F68B3DBFFC9DE3409321
X-7FA49CB5: 70AAF3C13DB7016878DA827A17800CE761D033F9D5DE9138D82A6BABE6F325AC1CE03F62A64D27DABCF491FFA38154B613377AFFFEAFD269176DF2183F8FC7C06C0A440987CA342DC2099A533E45F2D0395957E7521B51C2CFCAF695D4D8E9FCEA1F7E6F0F101C6778DA827A17800CE7AD2F2D6F6013FF7F8F08D7030A58E5ADC58D69EE07B14084F39EFFDF887939037866D6147AF826D8B91DE969C5F98B02D02D1BD12E9D3DB44C4B52BB96C3907120879F7C8C5043D14489FFFB0AA5F4BF176DF2183F8FC7C06CDB2E15ACB7FB748941B15DA834481F8AA50765F79006377C70927E34808485389733CBF5DBD5E9B5C8C57E37DE458B9E9CE733340B9D5F3BBE47FD9DD3FB595F5C1EE8F4F765FC72CEEB2601E22B093A03B725D353964B0B7D0EA88DDEDAC722CA9DD8327EE4930A3850AC1BE2E735157381330E1A1978C4224003CC83647689D4C264860C145E
X-C1DE0DAB: 0D63561A33F958A52679123E4AA7B9A05002B1117B3ED696213F302803EA7958BFF4097FFC9E796F823CB91A9FED034534781492E4B8EEAD0D89974173551D4FBDAD6C7F3747799A
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191318BB3CFADBE9C2077DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D6595C6966E5EB58B71DCBBB31E6B7C42116F9AEDBD1F86D1884347A765F06FC2E32AB3B4CAD39C4E0AFB8341EE9D5BE9A0AF60A1048E9ED5B19E844E620F9249A342DE81A9B463737D452EE4E5D9E54FDA4A7285BF96B6084FC04ABF6830182CDC9636A84B7A5BCCA8D5811D22EBD454E4C3FCF178C6DD14203
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+Od3uM/CLT152eL7j4ZacoUSF0MSa0v5VBmEtSutdC50BIKdL3VIRlkt/X9Gr7QWYXnzB8QdCJkB6LM/UMByHIkuslEuU8a7QkmtfX1dWwU7B
X-Mailru-MI: 20000080010000000000000800
X-Mailru-Sender: 7016F810D1C97269140FBE044B9D99901A79356EB4E626B03DE06ABAFEAF670560AB9857BBE5F3A93BAC9576598D9BA2EBA0A745CA6737B8FFAD13A022AB1F614124F560AB610940C436427D37DF3292C4F526E4D982966F64D7B7DF75B912090E1AB2D99AE2B533153A224C10D7E649D17C839FB7CE59BD3DDE9B364B0DF289AE208404248635DF
X-Mras: Ok
X-Spam: undefined
Received-SPF: pass client-ip=95.163.59.41; envelope-from=domestos48@mail.ru;
 helo=send202.i.mail.ru
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 FREEMAIL_REPLYTO_END_DIGIT=0.25, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
Reply-to:  =?UTF-8?B?0JTQvNC40YLRgNC40Lkg0JrQvtC60L7RgNC10LI=?=
 <domestos48@mail.ru>
X-ACL-Warn: ,  =?UTF-8?B?0JTQvNC40YLRgNC40Lkg0JrQvtC60L7RgNC10LI=?= <domestos48@mail.ru>
From:  =?UTF-8?B?0JTQvNC40YLRgNC40Lkg0JrQvtC60L7RgNC10LI=?= via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


----ALT--87b98B12Be69cCDdB3C5eBdB261b231B1797818926
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: base64

VGhhbmtzIGZvciB0aGUgcmV2aWV3IQoKSSd2ZSBhZGRyZXNzZWQgeW91ciBjb21tZW50cyBpbiB2
Mi4gSW4gcGFydGljdWxhciwgSSBhZGRlZCBhIHRlc3QgY292ZXJpbmcgdGhlIFZTLXN0YWdlIHJl
bWFwcGluZyBjYXNlIHlvdSBwb2ludGVkIG91dC4KClRoZSB1cGRhdGVkIHBhdGNoIGhhcyBiZWVu
IHNlbnQgdG8gcWVtdS1kZXZlbC4=

----ALT--87b98B12Be69cCDdB3C5eBdB261b231B1797818926
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: base64

CjxIVE1MPjxCT0RZPjxwPiZuYnNwOzwvcD48cD48c3Bhbj5UaGFua3MgZm9yIHRoZSByZXZpZXch
PC9zcGFuPjwvcD48cD48c3Bhbj5JJ3ZlIGFkZHJlc3NlZCB5b3VyIGNvbW1lbnRzIGluIHYyLiBJ
biBwYXJ0aWN1bGFyLCBJIGFkZGVkIGEgdGVzdCBjb3ZlcmluZyB0aGUgVlMtc3RhZ2UgcmVtYXBw
aW5nIGNhc2UgeW91IHBvaW50ZWQgb3V0Ljwvc3Bhbj48L3A+PHA+PHNwYW4+VGhlIHVwZGF0ZWQg
cGF0Y2ggaGFzIGJlZW4gc2VudCB0byBxZW11LWRldmVsLjwvc3Bhbj48L3A+PC9CT0RZPjwvSFRN
TD4K

----ALT--87b98B12Be69cCDdB3C5eBdB261b231B1797818926--

