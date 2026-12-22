Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D6A606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BR5h/QHX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eJHEw81Y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AHs5qpOx;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpBWFGRj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=XdZ82xSlbUCkxigKrYzJjqntKHOl44GDu3ixY1DprnA=; b=BR5h/QHXl6lktr12YxBodHf1qN
	Ru4lHkandv/0gwRTqCIeN+ozI2aRll+nJitjicgNXCrRuyxRBAQvGM4vhx7xLyCqvuJjqJit9A01L
	SipJOkmeyT2E/sbnAzqjlRJUP4nGPCfK+JtBPJPanQu7wlAb8bixn+YFJTuQDlkJ4bu8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfwqv-000000007LC-3kCH;
	Tue, 22 Dec 2026 10:12:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chenwei791129@gmail.com>) id 1xfwqs-000000007L5-0Kjk
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 10:12:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:From:
 In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-Transfer-Encoding
 :Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Vz/ijNCeAuqFtHQjwFv/afTGy5loGqRyXD5blcXUXpk=; b=eJHEw81YvUqJglQkgtt2M4Q9wI
 qRNNG1hFc0GfZ8l1NFudQxSCzMkcp6L8sfkyzMvkc7QFq53jJ+FC1j8agk6NjiL+8mPY10pB0kczv
 u93Ylt1vp91+tSuqw0Lo5VPvJqEmMGtDbcNVZZvOm2Puxinjdf4ftH7kCHe3MgeiZi5k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
 MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Vz/ijNCeAuqFtHQjwFv/afTGy5loGqRyXD5blcXUXpk=; b=AHs5qpOxKUWanauv/ThgvMBHrD
 zflfmYZVO9knkWxZrwCfSJmIC5W7pwrxM+wIoM9ztwXXjtKj6GZC5GK9Q7TfyVsUaPqNUlFo4MAaj
 7K92zZ/jTxfZIDjT4pP/kRWtCAE7R/3GpdPv2Wyj0SJ4XXjutAjw1S+UKq3C14hIh6hA=;
Received: from mail-qv1-f45.google.com ([209.85.219.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfwqq-000000006TJ-0rKL for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 10:12:13 +0000
Received: by mail-qv1-f45.google.com with SMTP id
 6a1803df08f44-924848d319bso4952526d6.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 02:12:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797934326; cv=none;
 d=google.com; s=arc-20260327;
 b=YTQp5QdRs77iLkd5F9SKnQJoyZsl6YTljYZKZaIvCll75UiVyRiCxYEabvqM/gMDxA
 IK+H92FSCsiEznP+DOqB2+uLSlDqtG7IAgLrF4flQNQ+hLkYWbsy/EEsSNzzm3KL5rno
 73DoGasD5G9j3NcEHeRVHD6/dQN2A1aBFRkJu3aQx8GvNk4ogkRmBDCCZbRdPKE9kivb
 36jQ5m3Gs5z028OOw2JKvSUSNiNrSk4PjXGUHLrMHOB1n6lN1LFU49EUbur1Glj4Ye4i
 OBLmFsc4b3bMKAtJyS2suIzdNBJGeIIHNKN39iNujfmXNJOIvUGZ+rOR4RV7QA8Lt3qM
 i0gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Vz/ijNCeAuqFtHQjwFv/afTGy5loGqRyXD5blcXUXpk=;
 fh=YZiBc6xvQklKB/f2SAcbKrRqzn8JJxeW1Uf3GUMfcJM=;
 b=DzTmwEq97BP3DI7l+gS4yVGQq4gAm8NPAq+uEjjngFLTk02ATG/MNOXrQNA5VB3ELm
 m2vi15oDBb3Rxe/UXrcr4AFXrYqllyuvJ6qqwF/zM0iNRdz9yDdbwsibYF9Mw0K2gYSc
 bjBbgajmjyg/k7fD95Y4XM+2VZYFXyBns5oBU+F1pz+RNFHc88gAiQIfM3H7elhuLBxT
 zfuIT1+C0bC2SMkSjaIr03cE+pCktTvJT2cc2bWDMDzLlf7tM5US2GHxFQHZakeMBaNN
 dMuxqOB07klwb15Ya/13u5qHDpcpuEKjlaTHhkygM0fOCW0266SXXegmuqyxbtwQC3Ps
 UbHA==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797934326; x=1798539126; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Vz/ijNCeAuqFtHQjwFv/afTGy5loGqRyXD5blcXUXpk=;
 b=SpBWFGRjYJzc5ENI8mMpLWGRBGlP+aje96+xH8S6JvuswLOR+Cve6otV6PNQnk2xnV
 lgffV6CFwVdRp+OExXazCAtS7qvK/tNOrk1NFGu/MYKCzUIohUXBEKZIhG1JzoeRfs0T
 NMkVFups+N62sA/RZbCvYg2WZHQog9nb9aKjUtHizlRMIpDs6UDHBSWOuoDlyv0ANyX2
 ha+1oyV0B64qO0p/7UIvzgjnJq2P+MSlrseZz/QHMuc9Zzi5cN0PXW9ejqjBN7pvxVlJ
 h5vBESoqqFR0M8YnQG57kTkZQWHh2a2u+WIKm+hv0oL/Pt4IiWy+VGjp4cmiGzDw9Poh
 tS+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797934326; x=1798539126;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Vz/ijNCeAuqFtHQjwFv/afTGy5loGqRyXD5blcXUXpk=;
 b=kAY6vcDFs5P6WPoscEZYDH8MMRuSXNe9t6yuUDttSM6VoOwjG4Juw9F3thD8R8ENSF
 1TTJY54CS11ZJDrrKRz0J+0smEq6oBhOct3pHSInGAzQqIUjBnxk0K1AyQmn2N/ngo1V
 hjpIGmDW9T4jUAAAxZRAVPBl2apuSDne/JPBrswYhcLCSW6UKzEIBVo+xP5HscyoGvXJ
 UmneZPJrcNTno2m9kggJOb3a40b0UNOdhAlCUs+/KyfaQF6yGiCo64yRBQ3lLyjKxTW3
 hmuxh1TpAyMIS+WD6Z7C73enDEN28TnwNvVFnGeH0V3ygLsRbhe2E7zwOOevB177+hH5
 hRRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGYmEVJxFDDRU7pvncTpWebPiy/FOwFPXbFC0FKs5urepMSPJFOB+eC0/coHO4MnoYwROyBna16b9SGhFAx@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEVpKwFNvQz+QZGDR/qO3SdZaaI7xCh/Pk2ZH7z0gWfkbDyAFhr
 XXjY3ARUS0c1NVFL72M6ejXAgz81f14Gt6U4J61h7hcjuWQY37nKpML084AUOL/BLynPknV+dO0
 hgUkhj9x4SmWyFr+B7QR1Jh3Cdb+JMq8=
X-Gm-Gg: AZFdTZeAveb/MQpVa249pDT9eLgj9p7665ApvBqaxhjFFTBYgBEU07WVeQGSeV0CYb7
 rWWynYjA8fqr+pIr89kWyt00yOxqwhHMMXumkGlZa4npxLJl8TFk8r3lQj4ud5nhWvGrZidPWkD
 PE8iQ1xljkqnAnPbdhaVh2Usyup9gFqeC97qCX2J/MdxsszrXEZEf5QYR1gELM/gHUm6eAb1CmP
 Z6fBDpMstm0sIo/Bo3rmfAyhWJKWk2bwZdcIySYyfYeSBDfJe137l0vcefSwMCXDYgAAXuxRLs6
 nLuF5vC49333/Rb5UY9dRUavWOqlRMHjIM7B2PkA9BcETf28m+xsqThaC3T+d72X/EtK+LvUy3X
 uKpjVQH8hlA7y/d64kGIf8PJncj0zUo98VksIFXBwGSNO0Tyif64kX6cZjcY=
X-Received: by 2002:a05:6214:848b:10b0:925:b356:5ff1 with SMTP id
 6a1803df08f44-925b3566083mr10816096d6.27.1797934326143; Tue, 22 Dec 2026
 02:12:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAHjAkRQ-fgj0nTzK+87thM_copPFzSqyun6PdTpjvf3SqfV8ZA@mail.gmail.com>
 <CAEsd45T0b8RQqhQxReqesHne8bp_LA2==B7-WTtcnfAX72BX=Q@mail.gmail.com>
 <ayof8J5m3STesxE9@greenie.muc.de>
In-Reply-To: <ayof8J5m3STesxE9@greenie.muc.de>
From: =?UTF-8?B?5a2r6L6w5aiB?= <chenwei791129@gmail.com>
Date: Tue, 22 Dec 2026 18:11:53 +0800
X-Gm-Features: Aa3M54rU81qMMHIsnmY8gm4mUqomFG7jlnXVO4tQVboHlgWWAKbqmO2dzllbq68
Message-ID: <CAHjAkRSms-p4RzczPw58AMioMr=L1FsNU4Ptd_83ZoPfGCNZRQ@mail.gmail.com>
To: Gert Doering <gert@greenie.muc.de>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xfwqq-000000006TJ-0rKL
Subject: Re: [Openvpn-devel] [RFC] Support reporting the hardware MAC
 address in IV_HWADDR on macOS with Private Wi-Fi Address enabled
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: openvpn-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jonathan and Gert,

Thanks to both of you for your feedback.

Jonathan, I agree that the VPN administrator should specify this in the
configuration file rather than leave it up to individual users to toggle
in the GUI.

Gert, thanks for clarifying that IV_HWADDR is sent during the initial
handshake, before PUSH_REQUEST/PUSH_REPLY, and that OpenVPN can make the
option non-pushable. That means there's no need for a pull-filter rule.

I've updated my implementation of --use-real-mac-address-as-iv-hwaddr
accordingly:

- The option is accepted only in a configuration file, not on the
  command line or via server push.
- It's disabled by default, preserving the current behavior.
- It only takes effect when push-peer-info is enabled and does not
  enable push-peer-info itself.
- It leaves the macOS Private Wi-Fi Address setting unchanged.

I'll send a separate patch to the list for review.

Thanks again,
Chen-Wei Sun


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
