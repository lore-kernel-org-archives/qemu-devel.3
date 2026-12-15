Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D42606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PC5ZM6DC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bq5xv5ux
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdRH0-0003PJ-46; Tue, 15 Dec 2026 07:04:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdRGx-0003O4-1b
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 07:04:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdRGt-0007QP-Ve
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 07:04:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797336282;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=Y8xLWSHGAVqCqjeO1oT4uKC7CR6rL37WQ6RP6XmIDAo=;
 b=PC5ZM6DCI+R7F8SW98gr/enNv4ND2sUiXMTRPJ/Uq3um2fQ2jRgCtohKR+cY0t1J3XEZXT
 gXHVCGrB67inO9tSWkv8JGUlHa5pfzxzhvjhm8n5Y3pKYYncX7pGOzVoarBt/RcmknVu6S
 /2rueMC8ZA78wGnw/phUhRQlLyCzpT8=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-567-LfugGlgFOf6IkOFD3uiAMg-1; Tue, 15 Dec 2026 12:04:39 +0000
X-MC-Unique: LfugGlgFOf6IkOFD3uiAMg-1
X-Mimecast-MFC-AGG-ID: LfugGlgFOf6IkOFD3uiAMg_1797336278
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bc23a9d3ddso6903595e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 04:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797336278; x=1797941078; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Y8xLWSHGAVqCqjeO1oT4uKC7CR6rL37WQ6RP6XmIDAo=;
 b=bq5xv5uxVJtIbIJVH+QcZA309PIeSPXWwBEmILZuU0zGsXEcQ5iuDB2L1UqFS2gYRA
 3w7MqMk/mGNz+7GERJ8JDoW+TPeGa1INGYn15JOImtIEkKHV2COVcrkY62ywVhV6ii9E
 nmieJIXByUIfWr0xPPwDaW651nUV++X/OtFgldVZfN52D6H/knZINlR8lb4+kjW2X87g
 gYdhOsUIMHLGG65+9VPBs/oabhQFOTkH5Z/axFoqT/mO4q6o/5LHWEf7+gjhNMbGlMEQ
 B1dbiOi8UIf/ii9jiINeB78MygxTPIPZxIun4LM1Vq/pLyPXAygCV0OTIhvR9I68Hr6i
 yNIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797336278; x=1797941078;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y8xLWSHGAVqCqjeO1oT4uKC7CR6rL37WQ6RP6XmIDAo=;
 b=EyIN6MIOt7d8PfIvvWWF27x/z6Cx7u6axZpTUVFjwxDSfda6O8RDfddFvSPc2r62+i
 YaVJzvIN7z/usZvKcXZ2Ke0G/OSQZAzQpXmPUYbPMB3NDUDTB0mlCsxwfza7PyEg/ZjS
 1v68+Y7R2uJg/Pwlt2VyKRX9V/8otQvqisma+z/aU3jMoWZm7pzzyabnjE1cExI2iJWK
 /NR/FVlwT8ZWg1V09VK8o5hctd/833dBw/ceK5QeMVL3Ee7X46W17nJQmf+JCfs9Cb/I
 263eV5zgIEtkAM/oe+p4hEE34nW3+7gp3wxHwx9ciQBCK9ySdYhMHTF184ECIrTVkx/a
 qZXg==
X-Forwarded-Encrypted: i=1;
 AL+hErFbhbD7+0Rnxz7TzWa9dY9iYHCs/aShyGNVGOZqGuNtq9BRe+90V4Tbro+MyYKpLtOZ5W101aamO/dX@nongnu.org
X-Gm-Message-State: AB4q+uEL+7NW7q6gmcDpYAZQNBcG3TBq6a/JTBHW4Jdgy5iXsjFy5EOg
 8VLqIEfQq+3zaoWcgkIJf0YDKWBARtrr8HQW0iNLjASemQAw8sjcTQmjgukIL9prT5rJSCLYJUA
 F8XsxWGp3c7fheQZwNA62nZtRIYPI7RQkm8Wkz+Gy9ADQiYxZamZQIPV/
X-Gm-Gg: AZFdTZcRBTmj0EL143MvmZ4VhtT3ZPRZ6razxnRBfVozmc98FC8E4gxU+7wciBDG/b6
 PRxP2X2eNSr5kzvY/sBQufmaOTiyD+FFajNRLVMqBTFbxrltp7cLkCVYyTkzTNdSfqqj2AwkAX8
 P3W4aWfNlKUm5cHPgotXDHqTZMkVsnc4zBxNXU2vzu+SMN9SezBTB+0QxHKJuyVAyBWQvGcjYcq
 GeEUJXSLkDxLh5+KldkjGtrKpfRx4p+iieGrEb/K7JjH1RFTtmbq9uIJTyAWNDrvx5m9AcaaiIB
 g/rIcwOWY72BEdXt0veVJVzSUDfh5uAWjraonhx1IgopWJfDfHL/CY4Hv2qQkiV3yg14EdVzOlV
 YqEeZ4rYz8y5lwuHUpgQYvk0HfkbGeF2Tqe0JeAr04OYO
X-Received: by 2002:a05:6000:2893:b0:48e:5550:c64c with SMTP id
 ffacd0b85a97d-4e559c4faafmr18127166f8f.14.1797336277479; 
 Tue, 15 Dec 2026 04:04:37 -0800 (PST)
X-Received: by 2002:a05:6000:2893:b0:48e:5550:c64c with SMTP id
 ffacd0b85a97d-4e559c4faafmr18127110f8f.14.1797336277002; 
 Tue, 15 Dec 2026 04:04:37 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95edc7056sm3063991f8f.43.2026.12.15.04.04.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 04:04:36 -0800 (PST)
Message-ID: <f91dde5d-019c-40a3-a4db-d72ef07e2677@redhat.com>
Date: Tue, 15 Dec 2026 13:04:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] tests/functional: add test_tap_migration
To: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, mst@redhat.com
Cc: peterx@redhat.com, qemu-devel@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Zhao Liu <zhao1.liu@intel.com>,
 Fabiano Rosas <farosas@suse.de>
References: <20261102154041.3799429-1-vsementsov@yandex-team.ru>
 <20261102154041.3799429-3-vsementsov@yandex-team.ru>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261102154041.3799429-3-vsementsov@yandex-team.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 02.11.26 um 16:40 schrieb Vladimir Sementsov-Ogievskiy:
> Add test for a new local-migration migration of virtio-net/tap, with fd
> passing through UNIX socket.
> 
> Signed-off-by: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
> Acked-by: Peter Xu <peterx@redhat.com>
> ---
>   tests/functional/x86_64/meson.build           |   1 +
>   tests/functional/x86_64/test_tap_migration.py | 425 ++++++++++++++++++
>   2 files changed, 426 insertions(+)
>   create mode 100755 tests/functional/x86_64/test_tap_migration.py
> 
> diff --git a/tests/functional/x86_64/meson.build b/tests/functional/x86_64/meson.build
> index bcda07620ff..a2bbc2bbd0e 100644
> --- a/tests/functional/x86_64/meson.build
> +++ b/tests/functional/x86_64/meson.build
> @@ -54,4 +54,5 @@ tests_x86_64_system_thorough = [
>     'virtio_gpu',
>     'rebuild_vmfd',
>     'vhost_vsock_cpr',
> +  'tap_migration',
>   ]
> diff --git a/tests/functional/x86_64/test_tap_migration.py b/tests/functional/x86_64/test_tap_migration.py
> new file mode 100755
> index 00000000000..a34bd94fd25
> --- /dev/null
> +++ b/tests/functional/x86_64/test_tap_migration.py
> @@ -0,0 +1,425 @@
> +#!/usr/bin/env python3
> +#
> +# Functional test that tests TAP local migration
> +# with fd passing
> +#
> +# Copyright (c) Yandex Technologies LLC, 2026
> +#
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +import os
> +import time
> +import subprocess
> +from subprocess import run
> +import signal
> +import ctypes
> +import ctypes.util
> +import unittest
> +from contextlib import contextmanager, ExitStack
> +
> +from qemu_test import (
> +    LinuxKernelTest,
> +    Asset,
> +    exec_command_and_wait_for_pattern,
> +    skipIfMissingCommands,
> +)
> +from qemu_test.decorators import skipWithoutSudo
> +
> +
> +GUEST_IP = "192.168.100.2"
> +GUEST_IP_MASK = f"{GUEST_IP}/24"
> +GUEST_MAC = "d6:0d:75:f8:0f:b7"
> +HOST_IP = "192.168.100.1"
> +HOST_IP_MASK = f"{HOST_IP}/24"
> +TAP_ID = "tap0"
> +TAP_ID2 = "tap1"
> +TAP_MAC = "e6:1d:44:b5:03:5d"

  Hi Vladimir!

This test uses hardcoded "tap0" and "tap1" names for the interfaces ... what 
if there is already such an interface on the host? I think that would result 
in a clash ... I think this test should handle this more gracefully, e.g. by 
skipping the test in this case?

> +NETNS = f"qemu_test_ns_{os.getpid()}"
> +
> +
> +def ip(args, check=True) -> None:
> +    """Run ip command with sudo"""
> +    run(["sudo", "ip"] + args, check=check)
> +
> +
> +@contextmanager
> +def switch_netns(netns_name):
> +    libc = ctypes.CDLL(ctypes.util.find_library("c"))
> +    netns_path = f"/var/run/netns/{netns_name}"

This is very specific to Linux ... maybe this test should get a 
@skipUnlessOperatingSystem('Linux') decorator below the other @skip... 
decorators, just to be sure?

> +    def switch_to_fd(fd, check: bool = False):
> +        """Switch to netns by file descriptor"""
> +        sys_setns = 308

setns is only 308 on x86, xtensa and mips hosts ... it has a different 
number on other host architecture, so if anybody tries to e.g. run this on a 
ppc64 machine, this falls apart.

> +        clone_newnet = 0x40000000
> +        ret = libc.syscall(sys_setns, fd, clone_newnet)

So this part doesn't run with sudo, does it? Is this syscall available for 
the normal users, or does this require any special capabilities?

> +        if check and ret != 0:
> +            raise RuntimeError("syscall SETNS failed")
> +
> +    with ExitStack() as stack:
> +        original_netns_fd = os.open("/proc/self/ns/net", os.O_RDONLY)
> +        stack.callback(os.close, original_netns_fd)
> +
> +        ip(["netns", "add", netns_name])
> +        stack.callback(ip, ["netns", "del", netns_name], check=False)
> +
> +        new_netns_fd = os.open(netns_path, os.O_RDONLY)
> +        stack.callback(os.close, new_netns_fd)
> +
> +        switch_to_fd(new_netns_fd)
> +        stack.callback(switch_to_fd, original_netns_fd, check=False)
> +
> +        yield
> +
> +
> +def del_tap(tap_name: str = TAP_ID) -> None:
> +    ip(["tuntap", "del", tap_name, "mode", "tap", "multi_queue"], check=False)
> +
> +
> +def init_tap(tap_name: str = TAP_ID, with_ip: bool = True) -> None:
> +    ip(["tuntap", "add", "dev", tap_name, "mode", "tap", "multi_queue"])
> +    if with_ip:
> +        ip(["link", "set", "dev", tap_name, "address", TAP_MAC])
> +        ip(["addr", "add", HOST_IP_MASK, "dev", tap_name])
> +    ip(["link", "set", tap_name, "up"])
> +
> +
> +def switch_network_to_tap2() -> None:
> +    ip(["link", "set", TAP_ID2, "down"])
> +    ip(["link", "set", TAP_ID, "down"])
> +    ip(["addr", "delete", HOST_IP_MASK, "dev", TAP_ID])
> +    ip(["link", "set", "dev", TAP_ID2, "address", TAP_MAC])
> +    ip(["addr", "add", HOST_IP_MASK, "dev", TAP_ID2])
> +    ip(["link", "set", TAP_ID2, "up"])
> +
> +
> +def parse_ping_line(line: str) -> float:
> +    # suspect lines like
> +    # [1748524876.590509] 64 bytes from 94.245.155.3 \
> +    #      (94.245.155.3): icmp_seq=1 ttl=250 time=101 ms
> +    spl = line.split()
> +    return float(spl[0][1:-1])
> +
> +
> +def parse_ping_output(out) -> float:
> +    lines = [x for x in out.split("\n") if x.startswith("[")]
> +
> +    max_gap = 0.0
> +    prev_timestamp = None
> +
> +    for line in lines:
> +        if "no ans" not in line:
> +            # This is a successful ping line
> +            try:
> +                timestamp = parse_ping_line(line)
> +                if prev_timestamp is not None:
> +                    gap = timestamp - prev_timestamp
> +                    if gap > max_gap:
> +                        max_gap = gap
> +                prev_timestamp = timestamp
> +            except (IndexError, ValueError):
> +                # Skip malformed lines
> +                continue
> +
> +    assert prev_timestamp is not None, "No successful pings found"
> +    assert max_gap > 0.0, "Need at least two successful pings to calculate gap"
> +
> +    return max_gap
> +
> +
> +def wait_migration_finish(source_vm, target_vm):
> +    migr_events = (
> +        ("MIGRATION", {"data": {"status": "completed"}}),
> +        ("MIGRATION", {"data": {"status": "failed"}}),
> +    )
> +
> +    source_e = source_vm.events_wait(migr_events)["data"]
> +    target_e = target_vm.events_wait(migr_events)["data"]
> +
> +    source_s = source_vm.cmd("query-status")["status"]
> +    target_s = target_vm.cmd("query-status")["status"]
> +
> +    assert (
> +        source_e["status"] == "completed"
> +        and target_e["status"] == "completed"
> +        and source_s == "postmigrate"
> +        and target_s == "paused"
> +    ), f"""Migration failed:
> +    SRC status: {source_s}
> +    SRC event: {source_e}
> +    TGT status: {target_s}
> +    TGT event:{target_e}"""
> +
> +
> +@skipIfMissingCommands("ip", "ping")
> +@skipWithoutSudo()
> +class TAPFdMigration(LinuxKernelTest):
> +    ASSET_ALPINE_ISO = Asset(
> +        (
> +            "https://dl-cdn.alpinelinux.org/"
> +            "alpine/v3.22/releases/x86_64/alpine-standard-3.22.1-x86_64.iso"
> +        ),
> +        "96d1b44ea1b8a5a884f193526d92edb4676054e9fa903ad2f016441a0fe13089",
> +    )
> +
> +    @classmethod
> +    def setUpClass(cls):
> +        super().setUpClass()
> +
> +        # The test namespace has no external connectivity.
> +        cls.ASSET_ALPINE_ISO.fetch()
> +
> +        try:
> +            cls.netns_context = switch_netns(NETNS)
> +            cls.netns_context.__enter__()
> +        except (OSError, subprocess.CalledProcessError) as e:
> +            raise unittest.SkipTest(f"can't switch network namespace: {e}")
> +
> +    @classmethod
> +    def tearDownClass(cls):
> +        if hasattr(cls, "netns_context"):
> +            cls.netns_context.__exit__(None, None, None)
> +        super().tearDownClass()
> +
> +    def setUp(self):
> +        super().setUp()
> +
> +        self.require_accelerator("kvm")
> +        self.set_machine("q35")
> +
> +        self.setup_shared_memory()
> +
> +        init_tap()
> +
> +        self.outer_ping_proc = None
> +
> +    def tearDown(self):
> +        with ExitStack() as stack:
> +            stack.callback(super().tearDown)
> +
> +            if self.shm_path:
> +                stack.callback(lambda p: (os.unlink(p) if os.path.exists(p)
> +                                         else None),
> +                               self.shm_path)
> +                self.shm_path = None
> +
> +            stack.callback(del_tap, TAP_ID2)
> +            stack.callback(del_tap, TAP_ID)
> +
> +            if self.outer_ping_proc:
> +                self.stop_outer_ping()
> +
> +    def start_outer_ping(self) -> None:
> +        assert self.outer_ping_proc is None
> +        self.outer_ping_log = self.scratch_file("ping.log")
> +        with open(self.outer_ping_log, "w", encoding="utf-8") as f:
> +            self.outer_ping_proc = subprocess.Popen(
> +                ["sudo", "ping", "-i", "0", "-O", "-D", GUEST_IP],
> +                text=True,
> +                stdout=f,
> +            )
> +
> +    def stop_outer_ping(self) -> str:
> +        assert self.outer_ping_proc
> +        self.outer_ping_proc.send_signal(signal.SIGINT)
> +
> +        self.outer_ping_proc.communicate(timeout=5)
> +        self.outer_ping_proc = None
> +
> +        with open(self.outer_ping_log, encoding="utf-8") as f:
> +            return f.read()
> +
> +    def stop_ping_and_check(self):
> +        ping_res = self.stop_outer_ping()
> +
> +        disconnect_time = parse_ping_output(ping_res)
> +        if disconnect_time > 0.5:
> +            self.fail(f"long disconnect time: {disconnect_time}")
> +
> +    def one_ping_from_guest(self, vm) -> None:
> +        exec_command_and_wait_for_pattern(
> +            self,
> +            f"ping -c 1 -W 1 {HOST_IP}",
> +            "1 packets transmitted, 1 packets received",
> +            "1 packets transmitted, 0 packets received",
> +            vm=vm,
> +        )
> +        self.wait_for_console_pattern("# ", vm=vm)
> +
> +    def one_ping_from_host(self) -> None:
> +        run(
> +            ["ping", "-c", "1", "-W", "1", GUEST_IP],
> +            stdout=subprocess.DEVNULL,
> +            check=True,
> +        )
> +
> +    def setup_shared_memory(self):
> +        self.shm_path = f"/dev/shm/qemu_test_{os.getpid()}"
> +
> +        try:
> +            with open(self.shm_path, "wb") as f:
> +                f.write(b"\0" * (1024 * 1024 * 1024))  # 1GB

Can you use the truncate() function from Python instead?

> +        except OSError as e:
> +            self.fail(f"Failed to create shared memory file: {e}")
> +
> +    def prepare_vm(self, vm, shm_path, incoming):
> +        if not vm:
> +            vm = self.vm
> +
> +        vm.set_console()
> +        vm.add_args("-accel", "kvm")
> +        vm.add_args("-device", "pcie-pci-bridge,id=pci.1,bus=pcie.0")
> +        vm.add_args("-m", "1G")
> +        vm.add_args("-net", "none")
> +
> +        vm.add_args(
> +            "-object",
> +            f"memory-backend-file,id=ram0,size=1G,mem-path={shm_path},share=on",
> +        )
> +        vm.add_args("-machine", "memory-backend=ram0")
> +
> +        vm.add_args(
> +            "-drive",
> +            f"file={self.ASSET_ALPINE_ISO.fetch()},media=cdrom,format=raw",
> +        )
> +
> +        vm.add_args("-S")
> +
> +        if incoming:
> +            vm.add_args("-incoming", "defer")
> +
> +    def add_virtio_net(
> +        self, vm, vhost: bool, tap_name: str, local: bool, incoming: bool
> +    ):
> +        netdev_params = {
> +            "id": "netdev.1",
> +            "vhost": vhost,
> +            "type": "tap",
> +            "queues": 4,
> +            "script": "no",
> +            "downscript": "no",
> +            "x-permit-local-migration": local,
> +        }
> +
> +        if not (local and incoming):
> +            netdev_params["vnet_hdr"] = True
> +            netdev_params["ifname"] = tap_name
> +
> +        vm.cmd("netdev_add", netdev_params)
> +
> +        vm.cmd(
> +            "device_add",
> +            driver="virtio-net-pci",
> +            romfile="",
> +            id="vnet.1",
> +            netdev="netdev.1",
> +            mq=True,
> +            vectors=18,
> +            bus="pci.1",
> +            mac=GUEST_MAC,
> +            disable_legacy="off",
> +        )
> +
> +    def set_migration_capabilities(self, vm, local):
> +        vm.cmd(
> +            "migrate-set-capabilities",
> +            {
> +                "capabilities": [
> +                    {"capability": "events", "state": True},
> +                    {"capability": "x-ignore-shared", "state": True},
> +                ]
> +            },
> +        )
> +        vm.cmd("migrate-set-parameters", {"local": local})
> +
> +    def setup_guest_network(self) -> None:
> +        exec_command_and_wait_for_pattern(self, "ip addr", "# ")
> +        exec_command_and_wait_for_pattern(
> +            self,
> +            f"ip addr add {GUEST_IP_MASK} dev eth0 && "
> +            "ip link set eth0 up && echo OK",
> +            "OK",
> +        )
> +        self.wait_for_console_pattern("# ")
> +
> +    def migrate(self, vm, mig_sock):
> +        vm.cmd("migrate", uri=f"unix:{mig_sock}")
> +
> +    def do_test_tap_fd_migration(self, vhost, local=True):
> +        socket_dir = self.socket_dir()
> +        mig_sock = os.path.join(socket_dir.name, "mig.sock")
> +
> +        # Setup second TAP if needed
> +        if not local:
> +            del_tap(TAP_ID2)
> +            init_tap(TAP_ID2, with_ip=False)
> +
> +        self.prepare_vm(self.vm, self.shm_path, False)
> +        self.vm.launch()
> +        self.set_migration_capabilities(self.vm, local=local)
> +        self.add_virtio_net(self.vm, vhost, TAP_ID, local, incoming=False)
> +
> +        self.vm.cmd("cont")
> +        self.wait_for_console_pattern("login:")
> +        exec_command_and_wait_for_pattern(self, "root", "# ")
> +
> +        self.setup_guest_network()
> +
> +        self.one_ping_from_guest(self.vm)
> +        self.one_ping_from_host()
> +        self.start_outer_ping()
> +
> +        # Get some successful pings before migration
> +        time.sleep(0.5)
> +
> +        target_vm = self.get_vm(name="target")
> +        self.prepare_vm(target_vm, self.shm_path, True)
> +
> +        target_vm.launch()
> +        if not local:
> +            tap_name = TAP_ID2
> +        else:
> +            tap_name = TAP_ID
> +        self.set_migration_capabilities(target_vm, local=local)
> +        self.add_virtio_net(target_vm, vhost, tap_name, local, incoming=True)
> +
> +        target_vm.cmd("migrate-incoming", {"uri": f"unix:{mig_sock}"})
> +
> +        self.log.info("Starting migration")
> +        self.migrate(self.vm, mig_sock)
> +
> +        self.log.info("Waiting for migration completion")
> +        wait_migration_finish(self.vm, target_vm)
> +
> +        # Switch network to tap1 if not using local-migration
> +        if not local:
> +            switch_network_to_tap2()
> +
> +        target_vm.cmd("cont")
> +
> +        self.log.info("Verifying PING on target VM after migration")
> +
> +        # Keep the stopped source alive while checking the target.
> +        time.sleep(0.3)
> +        self.stop_ping_and_check()
> +
> +        self.one_ping_from_guest(target_vm)
> +        self.one_ping_from_host()
> +
> +        self.vm.shutdown()
> +        target_vm.shutdown()
> +
> +    def test_tap_fd_migration(self):
> +        self.do_test_tap_fd_migration(False)
> +
> +    def test_tap_fd_migration_vhost(self):
> +        self.do_test_tap_fd_migration(True)
> +
> +    def test_tap_new_tap_migration(self):
> +        self.do_test_tap_fd_migration(False, local=False)
> +
> +    def test_tap_new_tap_migration_vhost(self):
> +        self.do_test_tap_fd_migration(True, local=False)
> +
> +
> +if __name__ == "__main__":
> +    LinuxKernelTest.main()


